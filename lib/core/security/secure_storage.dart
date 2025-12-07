import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  final FlutterSecureStorage _storage;

  SecureStorage({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  /// Save a string value securely
  Future<void> write({required String key, required String value}) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      throw Exception('Failed to save secure data: $e');
    }
  }

  /// Read a string value securely
  Future<String?> read({required String key}) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      throw Exception('Failed to read secure data: $e');
    }
  }

  /// Delete a specific key
  Future<void> delete({required String key}) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      throw Exception('Failed to delete secure data: $e');
    }
  }

  /// Delete all data
  Future<void> deleteAll() async {
    try {
      await _storage.deleteAll();
    } catch (e) {
      throw Exception('Failed to delete all secure data: $e');
    }
  }

  /// Check if key exists
  Future<bool> containsKey({required String key}) async {
    try {
      final value = await _storage.read(key: key);
      return value != null;
    } catch (e) {
      return false;
    }
  }

  /// Get all stored keys
  Future<Set<String>> getAllKeys() async {
    try {
      return await _storage.readAll();
    } catch (e) {
      return <String>{};
    }
  }

  /// Save user credentials
  Future<void> saveCredentials({
    required String email,
    required String password,
  }) async {
    await Future.wait([
      write(key: 'user_email', value: email),
      write(key: 'user_password', value: password),
    ]);
  }

  /// Get saved email
  Future<String?> getSavedEmail() => read(key: 'user_email');

  /// Get saved password
  Future<String?> getSavedPassword() => read(key: 'user_password');

  /// Clear saved credentials
  Future<void> clearCredentials() async {
    await Future.wait([
      delete(key: 'user_email'),
      delete(key: 'user_password'),
    ]);
  }
}
