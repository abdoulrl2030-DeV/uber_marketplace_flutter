import 'package:dio/dio.dart';
import '../../security/token_manager.dart';

class AuthInterceptor extends Interceptor {
  final TokenManager _tokenManager = TokenManager();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenManager.getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      handler.next(options);
    } catch (e) {
      handler.next(options);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Handle 401 Unauthorized
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = await _tokenManager.getRefreshToken();
        if (refreshToken != null) {
          // Here you would implement token refresh logic
          // For now, we'll just clear tokens
          await _tokenManager.clearTokens();
        }
      } catch (e) {
        await _tokenManager.clearTokens();
      }
    }
    handler.next(err);
  }
}
