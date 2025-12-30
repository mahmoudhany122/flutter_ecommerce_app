import 'package:dio/dio.dart';
import 'api_constants.dart';

class DioHelper {
  static Dio? _dio;

  // ═══════════════════════════════════════════
  // 🎯 Method 1: التهيئة
  // ═══════════════════════════════════════════
  static void init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // إضافة Interceptor لطباعة الـ Requests والـ Responses (مفيد للـ debugging)
    _dio!.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );
  }

  // ═══════════════════════════════════════════
  // 🎯 Method 2: GET Request
  // ═══════════════════════════════════════════
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? queryParameters,
    String? token,
  }) async {
    try {
      _dio!.options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      return await _dio!.get(
        url,
        queryParameters: queryParameters,
      );
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🎯 Method 3: POST Request
  // ═══════════════════════════════════════════
  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    String? token,
  }) async {
    try {
      _dio!.options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      return await _dio!.post(
        url,
        data: data,
        queryParameters: queryParameters,
      );
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🎯 Method 4: PUT Request
  // ═══════════════════════════════════════════
  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    String? token,
  }) async {
    try {
      _dio!.options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      return await _dio!.put(
        url,
        data: data,
        queryParameters: queryParameters,
      );
    } catch (e) {
      rethrow;
    }
  }

  // ═══════════════════════════════════════════
  // 🎯 Method 5: DELETE Request
  // ═══════════════════════════════════════════
  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    String? token,
  }) async {
    try {
      _dio!.options.headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      };

      return await _dio!.delete(
        url,
        data: data,
        queryParameters: queryParameters,
      );
    } catch (e) {
      rethrow;
    }
  }
}