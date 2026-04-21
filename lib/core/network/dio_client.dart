import 'package:dio/dio.dart';

import '../constants/api_url.dart';
import 'interceptors.dart';

class DioClient {
  late final Dio _dio;

  DioClient()
      : _dio = Dio(
    BaseOptions(
      baseUrl: ApiUrl.baseUrl,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      responseType: ResponseType.json,
      connectTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  )..interceptors.addAll(<Interceptor>[
    AuthorizationInterceptor(),
    LoggerInterceptor(),
  ]);

  /// ================= GET =================
  Future<Response> get(
      String url, {
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.get(
        url,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }
  //pathc
  Future<Response> patch(
      String url, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.patch(
        url,
        data: data,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// ================= DELETE =================
  Future<Response> delete(
      String url, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      return await _dio.delete(
        url,
        data: data,
        queryParameters: queryParameters,
      );
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// ================= POST =================
  Future<Response> post(
      String url, {
        dynamic data,
      }) async {
    try {
      return await _dio.post(url, data: data);
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  /// ================= PUT =================
  Future<Response> put(
      String url, {
        dynamic data,
      }) async {
    try {
      return await _dio.put(url, data: data);
    } on DioException catch (e) {
      throw Exception(_handleError(e));
    }
  }

  String _handleError(DioException e) {
    if (e.response != null) {
      return e.response?.data.toString() ?? "Server error";
    }
    return "No internet connection";
  }
}