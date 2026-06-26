import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import 'api_exception.dart';
import 'api_urls.dart';

class ApiService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiUrls.baseUrl,
      connectTimeout: const Duration(seconds: 300),
      receiveTimeout: const Duration(seconds: 300),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    ),
  );

  static void init() {
    // SSL for Dio specifically (works in both debug & release)
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          log("➡️ [API REQUEST]");
          log("URL : ${options.baseUrl}${options.path}");
          log("METHOD : ${options.method}");
          log("BODY : ${options.data}");

          return handler.next(options);
        },
        onResponse: (response, handler) {
          log("✅ [API RESPONSE]");
          log("URL : ${response.requestOptions.path}");
          log("STATUS : ${response.statusCode}");

          return handler.next(response);
        },
        onError: (error, handler) {
          log("❌ [API ERROR]");
          log("URL : ${error.requestOptions.path}");
          log("ERROR : ${error.message}");
          log("DATA : ${error.response?.data}");

          return handler.next(error);
        },
      ),
    );
  }

  static Future<dynamic> get(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get(path, queryParameters: query);

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static Future<dynamic> post(String path, {dynamic body}) async {
    try {
      final response = await _dio.post(path, data: body);

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static Future<dynamic> put(String path, {dynamic body}) async {
    try {
      final response = await _dio.put(path, data: body);

      log("handle error :  ${response.toString()}");

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static Future<dynamic> patch(String path, {dynamic body}) async {
    try {
      final response = await _dio.patch(path, data: body);

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static Future<dynamic> delete(String path) async {
    try {
      final response = await _dio.delete(path);

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static Future<dynamic> putMultipart(
    String path, {
    required FormData formData,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: formData,
        options: Options(headers: {"Content-Type": "multipart/form-data"}),
      );

      return response.data;
    } catch (error) {
      throw _handleError(error);
    }
  }

  static ApiException _handleError(dynamic error) {
    if (error is DioException) {
      /// Server responded with error
      if (error.response != null) {
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        if (data is Map<String, dynamic>) {
          return ApiException(
            code: data["error"] ?? "SERVER_ERROR",
            message: data["message"] ?? data["error"],
            correlationId: data["correlationId"],
            statusCode: statusCode,
          );
        }

        return ApiException(
          code: "UNKNOWN_SERVER_ERROR",
          statusCode: statusCode,
        );
      }

      /// Network related errors
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return ApiException(code: "CONNECTION_TIMEOUT");

        case DioExceptionType.sendTimeout:
          return ApiException(code: "REQUEST_TIMEOUT");

        case DioExceptionType.receiveTimeout:
          return ApiException(code: "RESPONSE_TIMEOUT");

        case DioExceptionType.connectionError:
          return ApiException(code: "NO_INTERNET");

        case DioExceptionType.cancel:
          return ApiException(code: "REQUEST_CANCELLED");

        default:
          return ApiException(code: "NETWORK_ERROR", message: error.message);
      }
    }

    return ApiException(code: "UNEXPECTED_ERROR");
  }

  static Future<Uint8List> getBytes(String path) async {
    try {
      final response = await _dio.get(
        path,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {"Accept": "application/pdf"},
        ),
      );
      return Uint8List.fromList(response.data);
    } catch (error) {
      throw _handleError(error);
    }
  }
}
