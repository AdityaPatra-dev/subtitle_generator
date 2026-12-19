abstract class SecureStorageService {
  Future<void> saveGroqKey(String key);
  Future<String?> getGroqKey();
  Future<void> deleteGroqKey();

  Future<void> saveGeminiKey(String key);
  Future<String?> getGeminiKey();
  Future<void> deleteGeminiKey();

  Future<void> saveDeepgramKey(String key);
  Future<String?> getDeepgramKey();
  Future<void> deleteDeepgramKey();

  Future<void> saveKeySecret(String keyId, String secret);
  Future<String?> getKeySecret(String keyId);
  Future<void> deleteKeySecret(String keyId);
  Future<Map<String, String>> getAllKeySecrets();
  Future<void> clearAllKeySecrets();

  Future<String?> getDeviceId();
  Future<void> saveDeviceId(String deviceId);

  Future<void> purgeAllCredentials();
}
