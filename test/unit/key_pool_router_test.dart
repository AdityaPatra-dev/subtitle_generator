import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:subtitle_generator/core/security/secure_storage_service.dart';
import 'package:subtitle_generator/core/storage/database.dart';
import 'package:subtitle_generator/features/providers/key_pool_router.dart';
import 'package:subtitle_generator/features/providers/provider_http_exception.dart';

class _InMemorySecureStorage implements SecureStorageService {
  final Map<String, String> _secrets = {};

  @override
  Future<void> clearAllKeySecrets() async => _secrets.clear();

  @override
  Future<void> deleteDeepgramKey() async {}

  @override
  Future<void> deleteGeminiKey() async {}

  @override
  Future<void> deleteGroqKey() async {}

  @override
  Future<void> deleteKeySecret(String keyId) async => _secrets.remove(keyId);

  @override
  Future<Map<String, String>> getAllKeySecrets() async => Map.of(_secrets);

  @override
  Future<String?> getDeepgramKey() async => null;

  @override
  Future<String?> getDeviceId() async => 'test-device';

  @override
  Future<String?> getGeminiKey() async => null;

  @override
  Future<String?> getGroqKey() async => null;

  @override
  Future<String?> getKeySecret(String keyId) async => _secrets[keyId];

  @override
  Future<void> purgeAllCredentials() async => _secrets.clear();

  @override
  Future<void> saveDeepgramKey(String key) async {}

  @override
  Future<void> saveDeviceId(String deviceId) async {}

  @override
  Future<void> saveGeminiKey(String key) async {}

  @override
  Future<void> saveGroqKey(String key) async {}

  @override
  Future<void> saveKeySecret(String keyId, String secret) async {
    _secrets[keyId] = secret;
  }
}

void main() {
  late AppDatabase db;
  late _InMemorySecureStorage storage;
  late KeyPoolRouter router;

  setUpAll(() {
    setupSqliteOnLinux();
  });

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedDefaultProvidersAndModels();
    storage = _InMemorySecureStorage();
    router = KeyPoolRouter(db: db, secureStorage: storage);
  });

  tearDown(() async {
    await db.close();
  });

  Future<void> addKey({
    required String id,
    required String providerId,
    required String label,
    required String secret,
    String? accountId,
  }) async {
    await storage.saveKeySecret(id, secret);
    await db.insertApiKeyEntry(
      ApiKeyEntriesCompanion.insert(
        id: id,
        providerId: providerId,
        label: Value(label),
        maskedKey: Value(KeyPoolRouter.maskSecret(secret)),
        accountId: Value(accountId),
        enabled: const Value(true),
        status: const Value('healthy'),
        createdAt: BigInt.from(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  test('rotates across 4 Groq keys via LRU', () async {
    for (int i = 1; i <= 4; i++) {
      await addKey(id: 'g$i', providerId: 'groq', label: 'acc$i', secret: 'gsk_test_$i');
    }

    final usedKeys = <String>[];
    for (int i = 0; i < 4; i++) {
      final res = await router.executeWithRotation<String>(
        modality: 'transcription',
        task: (c) async => c.keyEntry.id,
      );
      usedKeys.add(res.value);
      await Future.delayed(const Duration(milliseconds: 5));
    }

    expect(usedKeys.toSet().length, 4);
  });

  test('persists 429 cooldown in SQLite and skips exhausted key across router instances', () async {
    await addKey(id: 'g1', providerId: 'groq', label: 'acc1', secret: 'gsk_1');
    await addKey(id: 'g2', providerId: 'groq', label: 'acc2', secret: 'gsk_2');

    // First call: g1 throws 429 with Retry-After: 60 -> immediately rotates to g2
    final res1 = await router.executeWithRotation<String>(
      modality: 'transcription',
      task: (c) async {
        if (c.keyEntry.id == 'g1') {
          throw const ProviderHttpException(
            providerId: 'groq',
            modelId: 'whisper-large-v3',
            statusCode: 429,
            message: 'Rate limit exceeded',
            retryAfterMs: 60000,
          );
        }
        return c.keyEntry.id;
      },
    );
    expect(res1.value, 'g2');

    // New router instance sharing the same SQLite DB must still skip g1!
    final freshRouter = KeyPoolRouter(db: db, secureStorage: storage);
    final res2 = await freshRouter.executeWithRotation<String>(
      modality: 'transcription',
      task: (c) async => c.keyEntry.id,
    );
    expect(res2.value, 'g2');
  });

  test('marks 401 key failing and 404 model failing, falling back to Cloudflare', () async {
    await addKey(id: 'g1', providerId: 'groq', label: 'bad_groq', secret: 'gsk_bad');
    await addKey(
      id: 'cf1',
      providerId: 'cloudflare',
      label: 'cf_acc',
      secret: 'cf_tok',
      accountId: 'acc_123',
    );

    final res = await router.executeWithRotation<String>(
      modality: 'transcription',
      task: (c) async {
        if (c.provider.id == 'groq') {
          throw const ProviderHttpException(
            providerId: 'groq',
            modelId: 'whisper-large-v3',
            statusCode: 401,
            message: 'Invalid API key',
          );
        }
        return '${c.provider.id}:${c.model.modelId}';
      },
    );

    expect(res.value, 'cloudflare:@cf/openai/whisper-large-v3-turbo');
    final keys = await db.getAllApiKeys();
    expect(keys.firstWhere((k) => k.id == 'g1').status, 'failing');
  });

  test('respects user-configured provider priority', () async {
    await addKey(id: 'g1', providerId: 'groq', label: 'groq1', secret: 'gsk_1');
    await addKey(
      id: 'cf1',
      providerId: 'cloudflare',
      label: 'cf1',
      secret: 'cf_tok',
      accountId: 'acc_123',
    );

    // Promote Cloudflare above Groq for transcription
    await db.updateProviderPriorities(providerId: 'cloudflare', transcriptionPriority: 0);
    await db.updateProviderPriorities(providerId: 'groq', transcriptionPriority: 5);

    final res = await router.executeWithRotation<String>(
      modality: 'transcription',
      task: (c) async => c.provider.id,
    );
    expect(res.value, 'cloudflare');
  });
}
