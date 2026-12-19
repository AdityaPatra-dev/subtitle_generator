import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';
import '../../core/providers.dart';
import '../../core/services/update_checker_service.dart';
import '../../core/storage/database.dart';
import '../../features/providers/key_pool_router.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final UpdateCheckerService _updateChecker = UpdateCheckerService();
  bool _isCheckingUpdate = false;
  String _currentAppVersion = '1.0.11+12';

  String _priorityMode = 'transcription'; // 'transcription' | 'translation'
  final Set<String> _testingKeyIds = {};
  final Set<String> _expandedModelProviders = {};

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
    // Ensure legacy keys & built-in providers are initialized once
    Future.microtask(() => ref.read(keyPoolRouterProvider).migrateLegacyKeysIfNeeded());
  }

  Future<void> _loadAppVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (mounted) {
        setState(() {
          _currentAppVersion = '${info.version}+${info.buildNumber}';
        });
      }
    } catch (_) {}
  }

  Future<void> _checkForUpdates() async {
    setState(() => _isCheckingUpdate = true);
    try {
      final updateInfo = await _updateChecker.checkForUpdates();
      if (!mounted) return;
      if (!updateInfo.isUpdateAvailable) {
        _showSnack('You are on the latest version (v$_currentAppVersion).', Colors.green);
        return;
      }
      _showUpdateDialog(updateInfo);
    } catch (_) {
      if (mounted) {
        _showSnack('Failed to check for updates. Check your internet connection.', Colors.orangeAccent);
      }
    } finally {
      if (mounted) setState(() => _isCheckingUpdate = false);
    }
  }

  void _showUpdateDialog(AppUpdateInfo updateInfo) {
    bool isDownloading = false;
    double downloadProgress = 0.0;
    String downloadStatus = '';

    showDialog(
      context: context,
      barrierDismissible: !isDownloading,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.darkCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: Row(
            children: [
              const Icon(Icons.system_update_rounded, color: AppTheme.accentCyan),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Update Available (v${updateInfo.latestVersion})',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Current: v$_currentAppVersion  ->  New: v${updateInfo.latestVersion}',
                  style: const TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(height: 12),
                Text(updateInfo.releaseNotes, style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.4)),
                if (isDownloading) ...[
                  const SizedBox(height: 16),
                  LinearProgressIndicator(value: downloadProgress > 0 ? downloadProgress : null),
                  const SizedBox(height: 8),
                  Text(downloadStatus, style: const TextStyle(fontSize: 12, color: AppTheme.accentCyan)),
                ],
              ],
            ),
          ),
          actions: [
            if (!isDownloading) ...[
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Later', style: TextStyle(color: Colors.white60)),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  if (updateInfo.apkDownloadUrl == null) {
                    final uri = Uri.parse(updateInfo.releaseUrl);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                    }
                    if (ctx.mounted) Navigator.pop(ctx);
                    return;
                  }
                  setDialogState(() {
                    isDownloading = true;
                    downloadStatus = 'Downloading APK...';
                  });
                  try {
                    await _updateChecker.downloadAndInstallUpdate(
                      downloadUrl: updateInfo.apkDownloadUrl!,
                      fileName: 'subtitle_generator_update.apk',
                      onProgress: (received, total) {
                        if (total > 0) {
                          setDialogState(() {
                            downloadProgress = received / total;
                            downloadStatus = 'Downloading: ${(downloadProgress * 100).toStringAsFixed(0)}%';
                          });
                        }
                      },
                    );
                    setDialogState(() => downloadStatus = 'Launching package installer...');
                  } catch (e) {
                    setDialogState(() {
                      isDownloading = false;
                      downloadStatus = '';
                    });
                    if (mounted) _showSnack('Installation failed: $e', Colors.redAccent);
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryViolet),
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Update Now'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? _dashboardUrlFor(AiProviderEntry provider) {
    switch (provider.kind) {
      case 'groq':
        return 'https://console.groq.com/keys';
      case 'cloudflare':
        return 'https://dash.cloudflare.com/profile/api-tokens';
      case 'gemini':
        return 'https://aistudio.google.com/apikey';
      case 'deepgram':
        return 'https://console.deepgram.com/';
      default:
        return null;
    }
  }

  Future<void> _openDashboardUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showSnack(String msg, Color bg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: bg, behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _moveProviderPriority(
    List<AiProviderEntry> sorted,
    int index,
    int delta,
  ) async {
    final targetIdx = index + delta;
    if (targetIdx < 0 || targetIdx >= sorted.length) return;
    final db = ref.read(databaseProvider);

    final reordered = List<AiProviderEntry>.from(sorted);
    final item = reordered.removeAt(index);
    reordered.insert(targetIdx, item);

    for (int i = 0; i < reordered.length; i++) {
      final p = reordered[i];
      if (_priorityMode == 'transcription') {
        await db.updateProviderPriorities(providerId: p.id, transcriptionPriority: i + 1);
      } else {
        await db.updateProviderPriorities(providerId: p.id, translationPriority: i + 1);
      }
    }
  }

  Future<void> _showAddKeyDialog(AiProviderEntry provider) async {
    final labelCtrl = TextEditingController();
    final keyCtrl = TextEditingController();
    final accountIdCtrl = TextEditingController();
    bool obscure = true;
    bool testOnSave = true;
    bool isSaving = false;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: AppTheme.darkCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: Text(
            'Add ${provider.name} Key',
            style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: labelCtrl,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: const InputDecoration(
                    labelText: 'Account Label (e.g. account1, work)',
                    labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                  ),
                ),
                const SizedBox(height: 12),
                if (provider.kind == 'cloudflare') ...[
                  TextField(
                    controller: accountIdCtrl,
                    style: const TextStyle(color: Colors.white, fontSize: 14, fontFamily: 'monospace'),
                    decoration: const InputDecoration(
                      labelText: 'Cloudflare Account ID',
                      labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                TextField(
                  controller: keyCtrl,
                  obscureText: obscure,
                  style: const TextStyle(color: Colors.white, fontSize: 14, fontFamily: 'monospace'),
                  decoration: InputDecoration(
                    labelText: provider.kind == 'cloudflare' ? 'Cloudflare API Token' : 'API Key',
                    labelStyle: const TextStyle(color: Colors.white60, fontSize: 13),
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscure ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                        color: Colors.white54,
                        size: 18,
                      ),
                      onPressed: () => setDialogState(() => obscure = !obscure),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (_dashboardUrlFor(provider) != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => _openDashboardUrl(_dashboardUrlFor(provider)!),
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      icon: const Icon(Icons.open_in_new_rounded, size: 14, color: AppTheme.accentCyan),
                      label: Text(
                        'Create ${provider.name} API Key',
                        style: const TextStyle(fontSize: 12, color: AppTheme.accentCyan),
                      ),
                    ),
                  ),
                CheckboxListTile(
                  value: testOnSave,
                  onChanged: isSaving ? null : (v) => setDialogState(() => testOnSave = v ?? true),
                  title: const Text(
                    'Verify key & cache working models now',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: isSaving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton(
              onPressed: isSaving
                  ? null
                  : () async {
                      final secret = keyCtrl.text.trim();
                      final accId = accountIdCtrl.text.trim();
                      if (secret.isEmpty) return;
                      if (provider.kind == 'cloudflare' && accId.isEmpty) {
                        _showSnack('Cloudflare Account ID is required.', Colors.orangeAccent);
                        return;
                      }

                      setDialogState(() => isSaving = true);
                      final db = ref.read(databaseProvider);
                      final storage = ref.read(secureStorageProvider);
                      final router = ref.read(keyPoolRouterProvider);

                      final keyId = const Uuid().v4();
                      final label = labelCtrl.text.trim().isEmpty
                          ? 'Key ${DateTime.now().millisecondsSinceEpoch % 1000}'
                          : labelCtrl.text.trim();
                      final now = BigInt.from(DateTime.now().millisecondsSinceEpoch);

                      await storage.saveKeySecret(keyId, secret);
                      final entry = ApiKeyEntry(
                        id: keyId,
                        providerId: provider.id,
                        label: label,
                        maskedKey: KeyPoolRouter.maskSecret(secret),
                        accountId: accId.isEmpty ? null : accId,
                        enabled: true,
                        status: 'unknown',
                        createdAt: now,
                      );
                      await db.insertApiKeyEntry(ApiKeyEntriesCompanion.insert(
                        id: entry.id,
                        providerId: entry.providerId,
                        label: Value(entry.label),
                        maskedKey: Value(entry.maskedKey),
                        accountId: Value(entry.accountId),
                        enabled: const Value(true),
                        status: const Value('unknown'),
                        createdAt: now,
                      ));

                      if (testOnSave) {
                        final res = await router.verifyKeyAndCacheModels(
                          provider: provider,
                          keyEntry: entry,
                          secret: secret,
                        );
                        if (mounted) {
                          _showSnack(res.message, res.ok ? Colors.green : Colors.orangeAccent);
                        }
                      }

                      if (ctx.mounted) Navigator.pop(ctx);
                    },
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryViolet),
              child: isSaving
                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Text('Save Key'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddProviderDialog() async {
    final nameCtrl = TextEditingController();
    final baseUrlCtrl = TextEditingController(text: 'https://api.openai.com/v1');
    final sttModelCtrl = TextEditingController();
    final transModelCtrl = TextEditingController();

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Add Custom Provider',
          style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Add any OpenAI-compatible provider (e.g. OpenRouter, Fireworks, Together, Local vLLM).',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: const InputDecoration(
                  labelText: 'Provider Name (e.g. Fireworks)',
                  labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: baseUrlCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'monospace'),
                decoration: const InputDecoration(
                  labelText: 'Base URL (ending with /v1)',
                  labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: sttModelCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'monospace'),
                decoration: const InputDecoration(
                  labelText: 'Transcription Model ID (optional)',
                  labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: transModelCtrl,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontFamily: 'monospace'),
                decoration: const InputDecoration(
                  labelText: 'Translation Model ID (optional)',
                  labelStyle: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              final url = baseUrlCtrl.text.trim();
              final sttModel = sttModelCtrl.text.trim();
              final transModel = transModelCtrl.text.trim();
              if (name.isEmpty || url.isEmpty || (sttModel.isEmpty && transModel.isEmpty)) {
                _showSnack('Enter provider name, base URL, and at least one model ID.', Colors.orangeAccent);
                return;
              }

              final db = ref.read(databaseProvider);
              final providerId = 'custom_${const Uuid().v4().substring(0, 8)}';
              final existing = await db.getAllProviders();
              final nextPrio = existing.length + 1;

              await db.upsertProvider(AiProvidersCompanion.insert(
                id: providerId,
                name: name,
                kind: 'openai_compatible',
                baseUrl: url,
                transcriptionPriority: Value(nextPrio),
                translationPriority: Value(nextPrio),
                enabled: const Value(true),
                isBuiltIn: const Value(false),
                createdAt: BigInt.from(DateTime.now().millisecondsSinceEpoch),
              ));

              if (sttModel.isNotEmpty) {
                await db.upsertProviderModel(ProviderModelsCompanion.insert(
                  id: '$providerId::transcription::$sttModel',
                  providerId: providerId,
                  modelId: sttModel,
                  displayName: '$sttModel ($name)',
                  modality: 'transcription',
                  priority: const Value(0),
                  supportsTimestamps: const Value(true),
                ));
              }
              if (transModel.isNotEmpty) {
                await db.upsertProviderModel(ProviderModelsCompanion.insert(
                  id: '$providerId::translation::$transModel',
                  providerId: providerId,
                  modelId: transModel,
                  displayName: '$transModel ($name)',
                  modality: 'translation',
                  priority: const Value(0),
                ));
              }

              if (ctx.mounted) Navigator.pop(ctx);
              _showSnack('Added custom provider "$name". Add API keys to activate it.', Colors.green);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryViolet),
            child: const Text('Add Provider'),
          ),
        ],
      ),
    );
  }

  Future<void> _testExistingKey(AiProviderEntry provider, ApiKeyEntry keyEntry) async {
    setState(() => _testingKeyIds.add(keyEntry.id));
    try {
      final storage = ref.read(secureStorageProvider);
      final secret = await storage.getKeySecret(keyEntry.id);
      if (secret == null || secret.isEmpty) {
        _showSnack('Missing secret for ${keyEntry.label}. Delete and re-add key.', Colors.redAccent);
        return;
      }
      final res = await ref.read(keyPoolRouterProvider).verifyKeyAndCacheModels(
            provider: provider,
            keyEntry: keyEntry,
            secret: secret,
          );
      _showSnack('${keyEntry.label}: ${res.message}', res.ok ? Colors.green : Colors.redAccent);
    } finally {
      if (mounted) setState(() => _testingKeyIds.remove(keyEntry.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? AppTheme.darkCard : Colors.white;
    final borderCol = isDark ? AppTheme.borderSubtle : Colors.black.withValues(alpha: 0.08);
    final textPrimary = isDark ? Colors.white : const Color(0xFF0F172A);
    final textSecondary = isDark ? Colors.white60 : const Color(0xFF64748B);

    final providers = ref.watch(aiProvidersStreamProvider).valueOrNull ?? [];
    final allKeys = ref.watch(apiKeyEntriesStreamProvider).valueOrNull ?? [];
    final allModels = ref.watch(providerModelsStreamProvider).valueOrNull ?? [];
    final cooldowns = ref.watch(cooldownsStreamProvider).valueOrNull ?? [];
    final nowMs = DateTime.now().millisecondsSinceEpoch;

    final sortedProviders = providers
        .where((p) => allModels.any((m) => m.providerId == p.id && m.modality == _priorityMode))
        .toList()
      ..sort((a, b) {
        final pa = _priorityMode == 'transcription' ? a.transcriptionPriority : a.translationPriority;
        final pb = _priorityMode == 'transcription' ? b.transcriptionPriority : b.translationPriority;
        return pa.compareTo(pb);
      });

    return Scaffold(
      backgroundColor: isDark ? AppTheme.darkSurface : const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Providers, Keys & Routing',
          style: TextStyle(fontWeight: FontWeight.w700, color: textPrimary),
        ),
        actions: [
          IconButton(
            tooltip: 'Add Custom Provider',
            icon: const Icon(Icons.add_circle_outline_rounded, color: AppTheme.accentCyan),
            onPressed: _showAddProviderDialog,
          ),
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: isDark ? Colors.amberAccent : const Color(0xFF475569),
            ),
            onPressed: () {
              ref.read(themeModeProvider.notifier).state = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Provider Priority Header ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderCol),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.swap_vert_rounded, color: AppTheme.accentCyan, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Provider Priority & Rotation',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: textPrimary),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: _showAddProviderDialog,
                        icon: const Icon(Icons.add_rounded, size: 16),
                        label: const Text('Add Provider', style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Exhausted keys automatically enter SQLite cooldown and rotate to the next healthy key or fallback provider.',
                    style: TextStyle(color: textSecondary, fontSize: 12, height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      ChoiceChip(
                        label: const Text('Transcription Order'),
                        selected: _priorityMode == 'transcription',
                        onSelected: (_) => setState(() => _priorityMode = 'transcription'),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Translation Order'),
                        selected: _priorityMode == 'translation',
                        onSelected: (_) => setState(() => _priorityMode = 'translation'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // --- Provider Cards ---
            for (int idx = 0; idx < sortedProviders.length; idx++) ...[
              _buildProviderSection(
                provider: sortedProviders[idx],
                index: idx,
                totalCount: sortedProviders.length,
                sortedProviders: sortedProviders,
                keys: allKeys.where((k) => k.providerId == sortedProviders[idx].id).toList(),
                models: allModels
                    .where((m) => m.providerId == sortedProviders[idx].id && m.modality == _priorityMode)
                    .toList(),
                cooldowns: cooldowns.where((c) => c.providerId == sortedProviders[idx].id && c.expiresAtMs.toInt() > nowMs).toList(),
                nowMs: nowMs,
                cardBg: cardBg,
                borderCol: borderCol,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),
              const SizedBox(height: 14),
            ],

            const SizedBox(height: 10),
            _buildUpdateCard(),
            const SizedBox(height: 20),

            // --- Purge Credentials ---
            OutlinedButton.icon(
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    backgroundColor: AppTheme.darkCard,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    title: const Text('Purge All Credentials?'),
                    content: const Text('This deletes all stored API keys and cooldowns from this device.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                        child: const Text('Purge All', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await ref.read(secureStorageProvider).purgeAllCredentials();
                  await ref.read(databaseProvider).deleteAllApiKeyEntries();
                  _showSnack('All credentials securely purged.', const Color(0xFF1E293B));
                }
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.redAccent,
                side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.4)),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              icon: const Icon(Icons.delete_forever_rounded),
              label: const Text('Purge All Stored API Keys'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProviderSection({
    required AiProviderEntry provider,
    required int index,
    required int totalCount,
    required List<AiProviderEntry> sortedProviders,
    required List<ApiKeyEntry> keys,
    required List<ProviderModelEntry> models,
    required List<RateLimitCooldownEntry> cooldowns,
    required int nowMs,
    required Color cardBg,
    required Color borderCol,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final db = ref.read(databaseProvider);
    final showModels = _expandedModelProviders.contains(provider.id);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: provider.enabled ? borderCol : Colors.redAccent.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryViolet.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${_priorityMode == 'transcription' ? 'STT' : 'Trans'} #${index + 1}',
                  style: const TextStyle(color: AppTheme.accentCyan, fontWeight: FontWeight.w800, fontSize: 12),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider.name,
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: textPrimary),
                    ),
                    Text(
                      '${keys.where((k) => k.enabled && k.status != 'failing').length}/${keys.length} active keys • ${models.where((m) => m.enabled).map((m) => m.modelId).join(', ')}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: textSecondary, fontSize: 11),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Move Up',
                icon: const Icon(Icons.arrow_upward_rounded, size: 18),
                onPressed: index > 0 ? () => _moveProviderPriority(sortedProviders, index, -1) : null,
              ),
              IconButton(
                tooltip: 'Move Down',
                icon: const Icon(Icons.arrow_downward_rounded, size: 18),
                onPressed: index < totalCount - 1 ? () => _moveProviderPriority(sortedProviders, index, 1) : null,
              ),
              Switch(
                value: provider.enabled,
                onChanged: (val) => db.updateProviderPriorities(providerId: provider.id, enabled: val),
              ),
            ],
          ),
          const SizedBox(height: 10),

          if (keys.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                'No keys added yet. Add 1 or more keys for automatic rotation.',
                style: TextStyle(color: textSecondary, fontSize: 12, fontStyle: FontStyle.italic),
              ),
            )
          else
            for (final keyEntry in keys) ...[
              _buildKeyRow(
                provider: provider,
                keyEntry: keyEntry,
                keyCooldowns: cooldowns.where((c) => c.keyId == keyEntry.id).toList(),
                nowMs: nowMs,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),
            ],

          const SizedBox(height: 8),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () => _showAddKeyDialog(provider),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryViolet,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Add Key', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => setState(() {
                  if (showModels) {
                    _expandedModelProviders.remove(provider.id);
                  } else {
                    _expandedModelProviders.add(provider.id);
                  }
                }),
                icon: Icon(showModels ? Icons.expand_less_rounded : Icons.expand_more_rounded, size: 16),
                label: Text('Models (${models.length})', style: const TextStyle(fontSize: 12)),
              ),
              const Spacer(),
              if (!provider.isBuiltIn)
                IconButton(
                  tooltip: 'Delete Custom Provider',
                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
                  onPressed: () => db.deleteCustomProvider(provider.id),
                ),
            ],
          ),
          if (_dashboardUrlFor(provider) != null) ...[
            const SizedBox(height: 4),
            InkWell(
              onTap: () => _openDashboardUrl(_dashboardUrlFor(provider)!),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.open_in_new_rounded, size: 13, color: AppTheme.accentCyan),
                    const SizedBox(width: 6),
                    Text(
                      'Get ${provider.name} API Key  •  ${_dashboardUrlFor(provider)!}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppTheme.accentCyan,
                        decoration: TextDecoration.underline,
                        decorationColor: AppTheme.accentCyan,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],

          if (showModels && models.isNotEmpty) ...[
            const Divider(height: 18),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: models.map((m) {
                final Color dotColor = m.healthStatus == 'working'
                    ? Colors.greenAccent
                    : (m.healthStatus == 'failing' ? Colors.redAccent : Colors.amberAccent);
                return FilterChip(
                  selected: m.enabled,
                  onSelected: (val) => db.updateProviderModelHealth(
                    id: m.id,
                    healthStatus: val && m.healthStatus == 'failing' ? 'unknown' : m.healthStatus,
                    enabled: val,
                  ),
                  avatar: Icon(Icons.circle, size: 10, color: dotColor),
                  label: Text(
                    '${m.modelId} (${m.modality == 'transcription' ? 'STT' : 'Trans'})',
                    style: const TextStyle(fontSize: 11),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildKeyRow({
    required AiProviderEntry provider,
    required ApiKeyEntry keyEntry,
    required List<RateLimitCooldownEntry> keyCooldowns,
    required int nowMs,
    required Color textPrimary,
    required Color textSecondary,
  }) {
    final db = ref.read(databaseProvider);
    final isTesting = _testingKeyIds.contains(keyEntry.id);

    String statusText = keyEntry.status == 'healthy'
        ? 'Ready'
        : (keyEntry.status == 'failing' ? 'Failing' : 'Untested');
    Color statusColor = keyEntry.status == 'healthy'
        ? Colors.greenAccent
        : (keyEntry.status == 'failing' ? Colors.redAccent : Colors.white54);

    if (keyCooldowns.isNotEmpty) {
      final maxExp = keyCooldowns.map((c) => c.expiresAtMs.toInt()).reduce((a, b) => a > b ? a : b);
      final remSec = ((maxExp - nowMs) / 1000).ceil();
      statusText = 'Cooldown ${remSec}s';
      statusColor = Colors.amberAccent;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${keyEntry.label}  •  ${keyEntry.maskedKey}',
                  style: TextStyle(color: textPrimary, fontSize: 12.5, fontWeight: FontWeight.w600),
                ),
                if (keyEntry.accountId != null && keyEntry.accountId!.isNotEmpty)
                  Text(
                    'Account: ${keyEntry.accountId}',
                    style: TextStyle(color: textSecondary, fontSize: 11, fontFamily: 'monospace'),
                  ),
                if (keyEntry.status == 'failing' && keyEntry.lastError != null)
                  Text(
                    keyEntry.lastError!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.redAccent, fontSize: 10.5),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              statusText,
              style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            tooltip: 'Test Key & Cache Working Models',
            icon: isTesting
                ? const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.verified_outlined, size: 18, color: AppTheme.accentCyan),
            onPressed: isTesting ? null : () => _testExistingKey(provider, keyEntry),
          ),
          Switch(
            value: keyEntry.enabled,
            onChanged: (val) => db.updateApiKeyEntry(ApiKeyEntriesCompanion(
              id: Value(keyEntry.id),
              enabled: Value(val),
            )),
          ),
          IconButton(
            tooltip: 'Delete Key',
            icon: const Icon(Icons.delete_outline_rounded, size: 18, color: Colors.white54),
            onPressed: () async {
              await ref.read(secureStorageProvider).deleteKeySecret(keyEntry.id);
              await db.deleteApiKeyEntry(keyEntry.id);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildUpdateCard() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderSubtle),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.system_update_alt_rounded, color: AppTheme.accentCyan, size: 22),
                const SizedBox(width: 10),
                const Text('Software Updates', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Colors.white)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.darkSurface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.borderSubtle),
                  ),
                  child: Text(
                    'v$_currentAppVersion',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppTheme.accentCyan),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Check for the latest features, native engine updates, and bug fixes directly from GitHub Releases.',
              style: TextStyle(color: Colors.white54, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: _isCheckingUpdate ? null : _checkForUpdates,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryViolet,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                icon: _isCheckingUpdate
                    ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.refresh_rounded, size: 16),
                label: Text(_isCheckingUpdate ? 'Checking GitHub...' : 'Check for Updates', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
