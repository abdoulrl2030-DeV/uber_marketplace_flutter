import 'package:dio/dio.dart';
import '../../../core/security/token_manager.dart';
import '../data/auth_api_client.dart';
import '../data/auth_local_datasource.dart';
import '../domain/user.dart';
import '../domain/auth_response.dart';

class AuthRepository {
  final AuthApiClient apiClient;
  final AuthLocalDataSource localDataSource;
  final TokenManager tokenManager;

  AuthRepository({
    required this.apiClient,
    required this.localDataSource,
    required this.tokenManager,
  });

  /// Login user
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      // Call API
      final authResponse = await apiClient.login(
        email: email,
        password: password,
      );

      // Save tokens
      await tokenManager.saveTokens(
        accessToken: authResponse.accessToken,
        refreshToken: authResponse.refreshToken,
        expiryInSeconds: authResponse.expiresIn,
      );

      // Get user profile
      final user = await apiClient.getProfile();

      // Save locally
      await localDataSource.saveUser(user);
      await localDataSource.saveUserType(user.userType);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Register user
  Future<User> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String userType,
  }) async {
    try {
      // Call API
      final authResponse = await apiClient.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
        userType: userType,
      );

      // Save tokens
      await tokenManager.saveTokens(
        accessToken: authResponse.accessToken,
        refreshToken: authResponse.refreshToken,
        expiryInSeconds: authResponse.expiresIn,
      );

      // Get user profile
      final user = await apiClient.getProfile();

      // Save locally
      await localDataSource.saveUser(user);
      await localDataSource.saveUserType(user.userType);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Get current user
  Future<User> getCurrentUser() async {
    try {
      // Check local storage first
      final localUser = localDataSource.getUser();
      if (localUser != null) {
        return localUser;
      }

      // Fetch from API
      final user = await apiClient.getProfile();
      await localDataSource.saveUser(user);
      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Update user profile
  Future<User> updateProfile({
    required String name,
    required String phone,
  }) async {
    try {
      final user = await apiClient.updateProfile(
        name: name,
        phone: phone,
      );
      await localDataSource.saveUser(user);
      return user;
    } catch (e) {
      rethrow;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await apiClient.logout();
      await tokenManager.clearTokens();
      await localDataSource.clearAuthData();
    } catch (e) {
      // Clear local data even if API call fails
      await tokenManager.clearTokens();
      await localDataSource.clearAuthData();
    }
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    return await tokenManager.hasValidTokens();
  }

  /// Get cached user
  User? getCachedUser() {
    return localDataSource.getUser();
  }
}
