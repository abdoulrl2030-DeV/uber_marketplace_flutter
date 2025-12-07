import 'package:get_storage/get_storage.dart';
import '../../../core/config/app_constants.dart';
import '../domain/user.dart';

class AuthLocalDataSource {
  final GetStorage _storage;

  AuthLocalDataSource({GetStorage? storage})
      : _storage = storage ?? GetStorage();

  /// Save user data locally
  Future<void> saveUser(User user) async {
    await _storage.write(AppConstants.userKey, user.toJson());
  }

  /// Get saved user data
  User? getUser() {
    final json = _storage.read(AppConstants.userKey);
    if (json != null) {
      return User.fromJson(json as Map<String, dynamic>);
    }
    return null;
  }

  /// Delete user data
  Future<void> deleteUser() async {
    await _storage.remove(AppConstants.userKey);
  }

  /// Save user type
  Future<void> saveUserType(String userType) async {
    await _storage.write(AppConstants.userTypeKey, userType);
  }

  /// Get user type
  String? getUserType() {
    return _storage.read(AppConstants.userTypeKey);
  }

  /// Check if user is logged in
  bool isUserLoggedIn() {
    return _storage.hasData(AppConstants.userKey);
  }

  /// Clear all auth data
  Future<void> clearAuthData() async {
    await Future.wait([
      _storage.remove(AppConstants.userKey),
      _storage.remove(AppConstants.userTypeKey),
    ]);
  }
}
