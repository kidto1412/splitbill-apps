import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:split_bill_app/core/constants/app_constants.dart';
import 'package:split_bill_app/core/errors/app_error.dart';

class DioClient {
  final Dio _dio;
  final Logger _logger = Logger();

  DioClient() : _dio = Dio(BaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    headers: {'Content-Type': 'application/json'},
  )) {
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
    _dio.interceptors.add(InterceptorsWrapper(
      onError: _handleError,
    ));
  }

  Future<Response> get(String path, {Map<String, dynamic>? params}) async {
    try {
      return await _dio.get(path, queryParameters: params);
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await _dio.post(path, data: data);
    } catch (e) {
      rethrow;
    }
  }

  void _handleError(DioException error, ErrorInterceptorHandler handler) {
    _logger.e('API Error: ${error.message}');
    if (error.response?.statusCode == 401) {
      // Handle unauthorized
    }
    handler.next(error);
  }

  Future<void> setToken(String token) async {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }
}