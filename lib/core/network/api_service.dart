import 'package:dio/dio.dart';
import 'package:hotel_management_system/core/constants/api_constants.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15).inMilliseconds,
      receiveTimeout: const Duration(seconds: 15).inMilliseconds,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // Add logging interceptor
    _dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }

  Future<Response> get(String endpoint, {Map<String, dynamic>? params}) async {
    try {
      return await _dio.get(
        endpoint,
        queryParameters: params,
        options: Options(
          extra: {'retries': 3}, // For potential retry mechanism
        ),
      );
    } on DioError catch (e) {
      if (e.type == DioErrorType.connectTimeout) {
        throw Exception('Connection timeout. Please check your internet connection.');
      } else if (e.type == DioErrorType.receiveTimeout) {
        throw Exception('Server response timeout. Please try again.');
      } else if (e.type == DioErrorType.response) {
        throw Exception('Server error: ${e.response?.statusCode}');
      } else if (e.type == DioErrorType.other) {
        throw Exception('Network error: ${e.message}');
      }
      rethrow;
    }
  }

  Future<Response> post(String endpoint, dynamic data) async {
    try {
      return await _dio.post(endpoint, data: data);
    } on DioError catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response> put(String endpoint, dynamic data) async {
    try {
      return await _dio.put(endpoint, data: data);
    } on DioError catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  Future<Response> delete(String endpoint) async {
    try {
      return await _dio.delete(endpoint);
    } on DioError catch (e) {
      _handleDioError(e);
      rethrow;
    }
  }

  void _handleDioError(DioError e) {
    if (e.type == DioErrorType.connectTimeout) {
      throw Exception('Connection timeout. Please check your internet connection.');
    } else if (e.type == DioErrorType.receiveTimeout) {
      throw Exception('Server response timeout. Please try again.');
    } else if (e.type == DioErrorType.response) {
      throw Exception('Server error: ${e.response?.statusCode}');
    } else if (e.type == DioErrorType.other) {
      throw Exception('Network error: ${e.message}');
    }
  }
}