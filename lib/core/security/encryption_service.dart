import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionService {
  late final encrypt.Key _key;
  late final encrypt.IV _iv;

  EncryptionService() {
    // Initialize with a secure key (in production, load from secure storage)
    _key = encrypt.Key.fromSecureRandom(32);
    _iv = encrypt.IV.fromSecureRandom(16);
  }

  /// Encrypt a string value
  String encryptString(String plainText) {
    try {
      final encrypter = encrypt.Encrypter(encrypt.AES(_key));
      final encrypted = encrypter.encrypt(plainText, iv: _iv);
      return encrypted.base64;
    } catch (e) {
      throw Exception('Encryption failed: $e');
    }
  }

  /// Decrypt a string value
  String decryptString(String encryptedText) {
    try {
      final encrypter = encrypt.Encrypter(encrypt.AES(_key));
      final decrypted = encrypter.decrypt64(encryptedText, iv: _iv);
      return decrypted;
    } catch (e) {
      throw Exception('Decryption failed: $e');
    }
  }

  /// Encrypt sensitive data like tokens
  String encryptToken(String token) => encryptString(token);

  /// Decrypt sensitive data like tokens
  String decryptToken(String encryptedToken) => decryptString(encryptedToken);
}
