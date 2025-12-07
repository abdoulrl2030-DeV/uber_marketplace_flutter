import 'package:dio/dio.dart';
import '../../../core/config/app_constants.dart';
import '../domain/user.dart';
import '../domain/auth_response.dart';

class AuthApiClient {
  final Dio dio;

  AuthApiClient({required this.dio});

  /// Login user
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
        AppConstants.authLogin,
        data: {
          'email': email,
          'password': password,
        },
      );

      return AuthResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Register user
  Future<AuthResponse> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String userType,
  }) async {
    try {
      final response = await dio.post(
        AppConstants.authRegister,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': phone,
          'userType': userType,
        },
      );

      return AuthResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get user profile
  Future<User> getProfile() async {
    try {
      final response = await dio.get(AppConstants.userProfile);
      return User.fromJson(response.data);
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
      final response = await dio.put(
        AppConstants.updateProfile,
        data: {
          'name': name,
          'phone': phone,
        },
      );

      return User.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await dio.post(AppConstants.authLogout);
    } catch (e) {
      rethrow;
    }
  }

  /// Refresh token
  Future<AuthResponse> refreshToken(String refreshToken) async {
    try {
      final response = await dio.post(
        AppConstants.authRefresh,
        data: {'refreshToken': refreshToken},
      );

      return AuthResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
