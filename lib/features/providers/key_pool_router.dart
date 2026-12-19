import 'dart:async';
import 'dart:convert';
import 'package:drift/drift.dart';
import '../../core/security/secure_storage_service.dart';
import '../../core/storage/database.dart';
import 'cloudflare_provider.dart';
import 'deepgram_provider.dart';
import 'gemini_provider.dart';
import 'groq_whisper_provider.dart';
import 'openai_compatible_provider.dart';
import 'provider_http_exception.dart';

class RoutedCandidate {
  final AiProviderEntry provider;
  final ProviderModelEntry model;
  final ApiKeyEntry keyEntry;
  final String secret;

  const RoutedCandidate({
    required this.provider,
    required this.model,
    required this.keyEntry,
    required this.secret,
  });

  String get cooldownKey => '${provider.id}::${model.modelId}::${keyEntry.id}';
}

class RoutedExecutionResult<T> {
  final T value;
  final RoutedCandidate usedCandidate;

  const RoutedExecutionResult({
    required this.value,
    required this.usedCandidate,
  });
}

/// FreeLLMAPI-inspired multi-key, multi-provider rotation engine with
/// SQLite-persisted cooldowns and cached model health tracking.
class KeyPoolRouter {
  final AppDatabase db;
  final SecureStorageService secureStorage;

  final Map<String, int> _inFlightPerKey = {};
  final Map<String, int> _consecutiveFailures = {};

  KeyPoolRouter({
    required this.db,
    required this.secureStorage,
  });

  static String maskSecret(String secret) {
    final s = secret.trim();
    if (s.length <= 8) return '••••••••';
    return '${s.substring(0, 4)}••••${s.substring(s.length - 4)}';
  }

  /// Migrates legacy single-key entries (`byok_groq_api_key`, etc.) into
  /// the new multi-key table once if `ApiKeyEntries` is empty.
  Future<void> migrateLegacyKeysIfNeeded() async {
    await db.seedDefaultProvidersAndModels();
    final existing = await db.getAllApiKeys();
    if (existing.isNotEmpty) return;

    final now = BigInt.from(DateTime.now().millisecondsSinceEpoch);
    final legacyPairs = <String, Future<String?>>{
      'groq': secureStorage.getGroqKey(),
      'gemini': secureStorage.getGeminiKey(),
      'deepgram': secureStorage.getDeepgramKey(),
    };

    for (final entry in legacyPairs.entries) {
      final secret = (await entry.value)?.trim();
      if (secret != null && secret.isNotEmpty) {
        final keyId = 'legacy_${entry.key}_1';
        await secureStorage.saveKeySecret(keyId, secret);
        await db.insertApiKeyEntry(
          ApiKeyEntriesCompanion.insert(
            id: keyId,
            providerId: entry.key,
            label: const Value('Default'),
            maskedKey: Value(maskSecret(secret)),
            enabled: const Value(true),
            status: const Value('healthy'),
            createdAt: now,
          ),
        );
      }
    }
  }

  /// Imports debug-seeded keys passed via `--dart-define=SEED_KEYS_B64=...`
  /// idempotently without storing any secrets in source files.
  Future<void> seedKeysFromBase64(String b64) async {
    if (b64.trim().isEmpty) return;
    await db.seedDefaultProvidersAndModels();
    final existingIds = (await db.getAllApiKeys()).map((k) => k.id).toSet();
    final now = BigInt.from(DateTime.now().millisecondsSinceEpoch);

    final decoded = jsonDecode(utf8.decode(base64Decode(b64.trim())));
    if (decoded is! List) return;

    for (final item in decoded) {
      if (item is! Map) continue;
      final id = item['id']?.toString() ?? '';
      final providerId = item['providerId']?.toString() ?? '';
      final label = item['label']?.toString() ?? '';
      final secret = item['secret']?.toString().trim() ?? '';
      final accountId = item['accountId']?.toString().trim();
      if (id.isEmpty || providerId.isEmpty || secret.isEmpty) continue;
      if (existingIds.contains(id)) continue;

      await secureStorage.saveKeySecret(id, secret);
      await db.insertApiKeyEntry(
        ApiKeyEntriesCompanion.insert(
          id: id,
          providerId: providerId,
          label: Value(label),
          maskedKey: Value(maskSecret(secret)),
          accountId: Value((accountId != null && accountId.isNotEmpty) ? accountId : null),
          enabled: const Value(true),
          status: const Value('healthy'),
          createdAt: now,
        ),
      );
    }
  }

  /// Builds the ordered list of runnable `(provider, model, key)` candidates
  /// for [modality] (`'transcription'` or `'translation'`), respecting:
  /// 1. User-configured provider priority
  /// 2. Model priority within each provider
  /// 3. Cached model health (`healthStatus != 'failing'`)
  /// 4. Key health (`enabled && status != 'failing'`)
  /// 5. Persisted `RateLimitCooldowns` (`expiresAtMs <= now`)
  Future<({List<RoutedCandidate> ready, int? earliestCooldownMs})> _resolveCandidates({
    required String modality,
    List<String>? excludedProviderIds,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    await db.purgeExpiredCooldowns(nowMs);

    final providers = await db.getAllProviders();
    final models = await db.getAllProviderModels();
    final keys = await db.getAllApiKeys();
    final secrets = await secureStorage.getAllKeySecrets();
    final cooldowns = await db.getActiveCooldowns(nowMs);

    final cooldownMap = <String, int>{};
    for (final c in cooldowns) {
      cooldownMap['${c.providerId}::${c.modelId}::${c.keyId}'] = c.expiresAtMs.toInt();
    }

    final activeProviders = providers.where((p) {
      if (!p.enabled) return false;
      if (excludedProviderIds != null && excludedProviderIds.contains(p.id)) {
        return false;
      }
      return true;
    }).toList();

    activeProviders.sort((a, b) {
      final pa = modality == 'transcription' ? a.transcriptionPriority : a.translationPriority;
      final pb = modality == 'transcription' ? b.transcriptionPriority : b.translationPriority;
      return pa.compareTo(pb);
    });

    final List<RoutedCandidate> ready = [];
    int? earliestCooldownMs;

    for (final provider in activeProviders) {
      final providerModels = models
          .where((m) =>
              m.providerId == provider.id &&
              m.modality == modality &&
              m.enabled &&
              m.healthStatus != 'failing')
          .toList()
        ..sort((a, b) => a.priority.compareTo(b.priority));

      if (providerModels.isEmpty) continue;

      final providerKeys = keys
          .where((k) => k.providerId == provider.id && k.enabled && k.status != 'failing')
          .toList();

      if (providerKeys.isEmpty) continue;

      for (final model in providerModels) {
        // Sort keys by (inFlightCount ASC, lastUsedAt ASC) for LRU + concurrency balance
        final sortedKeys = List<ApiKeyEntry>.from(providerKeys)
          ..sort((a, b) {
            final infA = _inFlightPerKey[a.id] ?? 0;
            final infB = _inFlightPerKey[b.id] ?? 0;
            if (infA != infB) return infA.compareTo(infB);
            final luA = a.lastUsedAt?.toInt() ?? 0;
            final luB = b.lastUsedAt?.toInt() ?? 0;
            return luA.compareTo(luB);
          });

        for (final key in sortedKeys) {
          final secret = secrets[key.id];
          if (secret == null || secret.trim().isEmpty) continue;
          if (provider.kind == 'cloudflare' && (key.accountId == null || key.accountId!.trim().isEmpty)) {
            continue;
          }

          final cdKey = '${provider.id}::${model.modelId}::${key.id}';
          final expires = cooldownMap[cdKey];
          if (expires != null && expires > nowMs) {
            if (earliestCooldownMs == null || expires < earliestCooldownMs) {
              earliestCooldownMs = expires;
            }
            continue;
          }

          ready.add(RoutedCandidate(
            provider: provider,
            model: model,
            keyEntry: key,
            secret: secret.trim(),
          ));
        }
      }
    }

    return (ready: ready, earliestCooldownMs: earliestCooldownMs);
  }

  /// Executes [task] with automatic key rotation, persisted cooldowns, and
  /// provider/model waterfall fallback.
  Future<RoutedExecutionResult<T>> executeWithRotation<T>({
    required String modality,
    required Future<T> Function(RoutedCandidate candidate) task,
    void Function(String statusMessage)? onStatus,
    int maxWaitForCooldownSeconds = 60,
  }) async {
    final Set<String> triedThisCall = {};
    bool waitedOnce = false;
    Object? lastError;

    while (true) {
      final resolved = await _resolveCandidates(modality: modality);
      final untried = resolved.ready
          .where((c) => !triedThisCall.contains(c.cooldownKey))
          .toList();

      if (untried.isEmpty) {
        final earliest = resolved.earliestCooldownMs;
        if (!waitedOnce && earliest != null) {
          final waitMs = earliest - DateTime.now().millisecondsSinceEpoch;
          if (waitMs > 0 && waitMs <= maxWaitForCooldownSeconds * 1000) {
            waitedOnce = true;
            triedThisCall.clear();
            onStatus?.call(
              'All active keys cooling down. Waiting ${(waitMs / 1000).ceil()}s for earliest reset...',
            );
            await Future.delayed(Duration(milliseconds: waitMs + 250));
            continue;
          }
        }
        throw lastError ??
            Exception(
              'No healthy $modality providers/keys available. Add or re-test API keys in Settings.',
            );
      }

      final candidate = untried.first;
      triedThisCall.add(candidate.cooldownKey);

      _inFlightPerKey[candidate.keyEntry.id] = (_inFlightPerKey[candidate.keyEntry.id] ?? 0) + 1;
      await db.updateApiKeyEntry(ApiKeyEntriesCompanion(
        id: Value(candidate.keyEntry.id),
        lastUsedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
      ));

      try {
        final value = await task(candidate);
        _consecutiveFailures.remove(candidate.cooldownKey);

        // Cache positive health status so we never need to probe redundantly
        if (candidate.keyEntry.status != 'healthy') {
          await db.updateApiKeyEntry(ApiKeyEntriesCompanion(
            id: Value(candidate.keyEntry.id),
            status: const Value('healthy'),
            lastError: const Value(null),
            lastCheckedAt: Value(BigInt.from(DateTime.now().millisecondsSinceEpoch)),
          ));
        }
        if (candidate.model.healthStatus != 'working') {
          await db.updateProviderModelHealth(
            id: candidate.model.id,
            healthStatus: 'working',
            lastError: null,
          );
        }

        return RoutedExecutionResult(value: value, usedCandidate: candidate);
      } catch (err) {
        lastError = err;
        await _handleFailure(candidate, err, onStatus: onStatus);
      } finally {
        final cur = _inFlightPerKey[candidate.keyEntry.id] ?? 1;
        _inFlightPerKey[candidate.keyEntry.id] = (cur - 1).clamp(0, 999);
      }
    }
  }

  Future<void> _handleFailure(
    RoutedCandidate candidate,
    Object err, {
    void Function(String statusMessage)? onStatus,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final pId = candidate.provider.id;
    final mId = candidate.model.modelId;
    final kId = candidate.keyEntry.id;

    if (err is ProviderHttpException) {
      if (err.isAuthOrBillingError) {
        await db.updateApiKeyEntry(ApiKeyEntriesCompanion(
          id: Value(kId),
          status: const Value('failing'),
          lastError: Value('HTTP ${err.statusCode}: ${err.message}'),
          lastCheckedAt: Value(BigInt.from(nowMs)),
        ));
        onStatus?.call(
          '${candidate.provider.name} key "${candidate.keyEntry.label}" failed (${err.statusCode}) — rotating...',
        );
        return;
      }

      if (err.isModelUnavailable) {
        await db.updateProviderModelHealth(
          id: candidate.model.id,
          healthStatus: 'failing',
          lastError: 'HTTP ${err.statusCode}: ${err.message}',
        );
        onStatus?.call(
          'Model $mId unavailable on ${candidate.provider.name} — falling back...',
        );
        return;
      }

      if (err.isRateLimit || err.isServerTransient) {
        final fails = (_consecutiveFailures[candidate.cooldownKey] ?? 0) + 1;
        _consecutiveFailures[candidate.cooldownKey] = fails;

        int durationMs;
        String source;
        if (err.retryAfterMs != null && err.retryAfterMs! > 0) {
          durationMs = err.retryAfterMs!;
          source = 'header';
        } else if (err.message.toLowerCase().contains('per day') ||
            err.message.toLowerCase().contains('rpd') ||
            err.message.toLowerCase().contains('daily')) {
          durationMs = const Duration(minutes: 60).inMilliseconds;
          source = 'heuristic';
        } else if (err.isRateLimit) {
          final secs = (45 * (1 << (fails - 1))).clamp(45, 600);
          durationMs = secs * 1000;
          source = 'heuristic';
        } else {
          durationMs = 20000;
          source = 'heuristic';
        }

        await db.setCooldown(
          providerId: pId,
          modelId: mId,
          keyId: kId,
          expiresAtMs: nowMs + durationMs,
          source: source,
          reason: 'HTTP ${err.statusCode ?? "net"}: ${err.message}',
        );
        onStatus?.call(
          '${candidate.provider.name} (${candidate.keyEntry.label}) on ${(durationMs / 1000).ceil()}s cooldown — rotating...',
        );
        return;
      }
    }

    // Generic/unknown error: apply short cooldown so we still rotate away
    await db.setCooldown(
      providerId: pId,
      modelId: mId,
      keyId: kId,
      expiresAtMs: nowMs + 30000,
      source: 'heuristic',
      reason: err.toString(),
    );
    onStatus?.call(
      '${candidate.provider.name} (${candidate.keyEntry.label}) error — rotating to next key...',
    );
  }

  /// Counts how many healthy, non-failing keys exist across active providers.
  Future<int> countHealthyKeysForModality(String modality) async {
    final resolved = await _resolveCandidates(modality: modality);
    return resolved.ready.map((c) => c.keyEntry.id).toSet().length;
  }

  /// On-demand key & working-model verification (only called from Settings).
  Future<({bool ok, String message})> verifyKeyAndCacheModels({
    required AiProviderEntry provider,
    required ApiKeyEntry keyEntry,
    required String secret,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    bool ok = false;
    String msg = '';

    try {
      switch (provider.kind) {
        case 'groq':
          final groqRes = await GroqWhisperProvider().validateApiKey(secret);
          ok = groqRes.isValid;
          if (ok) {
            final ids = await OpenAiCompatibleProvider().fetchAvailableModelIds(
              baseUrl: provider.baseUrl,
              apiKey: secret,
            );
            await _syncDiscoveredModelHealth(provider.id, ids);
            msg = 'Valid Groq key (${ids.length} models visible)';
          } else {
            msg = groqRes.errorMessage ?? 'Groq key rejected';
          }
          break;
        case 'cloudflare':
          ok = await CloudflareProvider().validateAccount(
            accountId: keyEntry.accountId ?? '',
            apiToken: secret,
            baseUrl: provider.baseUrl,
          );
          if (ok) {
            await _markProviderModelsWorking(provider.id);
            msg = 'Valid Cloudflare account & token';
          } else {
            msg = 'Cloudflare Account ID or Token invalid';
          }
          break;
        case 'gemini':
          final gemRes = await GeminiProvider().validateApiKey(secret);
          ok = gemRes.isValid;
          if (ok) {
            await _markProviderModelsWorking(provider.id);
            msg = 'Valid Google Gemini key';
          } else {
            msg = gemRes.errorMessage ?? 'Gemini key rejected';
          }
          break;
        case 'deepgram':
          final dgRes = await DeepgramNovaProvider().validateApiKey(secret);
          ok = dgRes.isValid;
          if (ok) {
            await _markProviderModelsWorking(provider.id);
            msg = 'Valid Deepgram key';
          } else {
            msg = dgRes.errorMessage ?? 'Deepgram key rejected';
          }
          break;
        default:
          ok = await OpenAiCompatibleProvider().validateKey(
            baseUrl: provider.baseUrl,
            apiKey: secret,
          );
          if (ok) {
            final ids = await OpenAiCompatibleProvider().fetchAvailableModelIds(
              baseUrl: provider.baseUrl,
              apiKey: secret,
            );
            await _syncDiscoveredModelHealth(provider.id, ids);
            msg = 'Valid endpoint (${ids.length} models)';
          } else {
            msg = 'Endpoint/key check failed';
          }
      }
    } catch (e) {
      ok = false;
      msg = e.toString();
    }

    await db.updateApiKeyEntry(ApiKeyEntriesCompanion(
      id: Value(keyEntry.id),
      status: Value(ok ? 'healthy' : 'failing'),
      lastError: Value(ok ? null : msg),
      lastCheckedAt: Value(BigInt.from(nowMs)),
    ));

    return (ok: ok, message: msg);
  }

  Future<void> _markProviderModelsWorking(String providerId) async {
    final models = await db.getAllProviderModels();
    for (final m in models.where((m) => m.providerId == providerId)) {
      await db.updateProviderModelHealth(
        id: m.id,
        healthStatus: 'working',
        lastError: null,
      );
    }
  }

  Future<void> _syncDiscoveredModelHealth(
    String providerId,
    List<String> availableIds,
  ) async {
    if (availableIds.isEmpty) {
      await _markProviderModelsWorking(providerId);
      return;
    }
    final availableSet = availableIds.toSet();
    final models = await db.getAllProviderModels();
    for (final m in models.where((m) => m.providerId == providerId)) {
      final isPresent = availableSet.contains(m.modelId);
      await db.updateProviderModelHealth(
        id: m.id,
        healthStatus: isPresent ? 'working' : 'failing',
        lastError: isPresent ? null : 'Not listed in /v1/models',
      );
    }
  }
}
