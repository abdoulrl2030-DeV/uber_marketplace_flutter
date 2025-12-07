import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../config/env.dart';
import '../config/app_constants.dart';
import 'interceptors/auth_interceptor.dart';

class DioClient {
  late final Dio _dio;
  final Logger _logger = Logger();

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: Env.apiBaseUrl,
        connectTimeout: const Duration(
          seconds: AppConstants.connectTimeout,
        ),
        receiveTimeout: const Duration(
          seconds: AppConstants.receiveTimeout,
        ),
        sendTimeout: const Duration(
          seconds: AppConstants.sendTimeout,
        ),
        contentType: 'application/json',
        headers: {
          'Accept': 'application/json',
          'User-Agent': 'UberMarketplace/1.0',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(AuthInterceptor());
    _dio.interceptors.add(_LoggingInterceptor(_logger));
  }

  /// GET request
  Future<T> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data as T;
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// POST request
  Future<T> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data as T;
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// PUT request
  Future<T> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data as T;
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// PATCH request
  Future<T> patch<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data as T;
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// DELETE request
  Future<T> delete<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data as T;
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// Handle errors
  void _handleError(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          _logger.e('Timeout Error: ${error.message}');
          break;
        case DioExceptionType.badResponse:
          _logger.e('Bad Response: ${error.response?.statusCode}');
          break;
        case DioExceptionType.cancel:
          _logger.e('Request Cancelled');
          break;
        case DioExceptionType.badCertificate:
          _logger.e('Bad Certificate');
          break;
        case DioExceptionType.connectionError:
          _logger.e('Connection Error: ${error.message}');
          break;
        case DioExceptionType.unknown:
          _logger.e('Unknown Error: ${error.message}');
          break;
      }
    } else {
      _logger.e('Unexpected error: $error');
    }
  }
}

class _LoggingInterceptor extends Interceptor {
  final Logger logger;

  _LoggingInterceptor(this.logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.i('Request: ${options.method} ${options.path}');
    logger.i('Headers: ${options.headers}');
    if (options.data != null) {
      logger.i('Data: ${options.data}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i('Response: ${response.statusCode} ${response.requestOptions.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e('Error: ${err.message}');
    handler.next(err);
  }
}
