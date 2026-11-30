import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:fattura_book_new_15_aug/scr/core/api/api_end_point.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/base_dio_services.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/dio_exception.dart';
import 'package:fattura_book_new_15_aug/scr/core/network/dio_interceptor.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:flutter/material.dart';

class DioService implements BaseDioServices {
  late final Dio dio;

  DioService() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        responseType: ResponseType.json,
        headers: {"Content-Type": "application/json", "accept": "*/*"},
      ),
    );

    dio.interceptors.add(DioInterceptor(dio));
  }

  // ==================== GET ====================

  @override
  Future<Map<String, dynamic>> get(String url, {Map<String, dynamic>? queryParameters}) async {
    try {
      final token = SharedPreferencesHelper.getToken();

      if (token.isNotEmpty) {
        dio.options.headers["Authorization"] = "Bearer $token";
      } else {
        dio.options.headers.remove("Authorization");
      }

      debugPrint("🌍 GET => $url");
      debugPrint("🔑 Token => ${token.isEmpty ? 'null' : token}");
      debugPrint("📤 HEADER => ${dio.options.headers}");
      debugPrint("📤 QUERY => $queryParameters");

      final response = await dio.get(url, queryParameters: queryParameters);

      debugPrint("✅ STATUS => ${response.statusCode}");
      debugPrint("📥 RESPONSE => ${response.data}");

      return handleResponse(response);
    } on DioException catch (e) {
      debugPrint("========== DIO ERROR ==========");
      debugPrint("URL        : ${e.requestOptions.uri}");
      debugPrint("METHOD     : ${e.requestOptions.method}");
      debugPrint("HEADERS    : ${e.requestOptions.headers}");
      debugPrint("STATUS     : ${e.response?.statusCode}");
      debugPrint("RESPONSE   : ${e.response?.data}");
      debugPrint("MESSAGE    : ${e.message}");
      debugPrint("===============================");

      throw DioExceptions.handle(e);
    }
  }

  // ==================== POST ====================

  @override
  Future<Map<String, dynamic>> post(
    String url,
    dynamic data, {
    Map<String, File>? files,
  }) async {
    try {
      final token = SharedPreferencesHelper.getToken();

      if (token.isNotEmpty) {
        dio.options.headers["Authorization"] = "Bearer $token";
      } else {
        dio.options.headers.remove("Authorization");
      }

      debugPrint("🌍 POST => ${dio.options.baseUrl}$url");
      debugPrint("🔑 Token => ${token.isEmpty ? 'null' : token}");
      debugPrint("📤 HEADER => ${dio.options.headers}");
      debugPrint("📤 BODY => $data");

      Response response;

      if (files != null && files.isNotEmpty) {
        final formData = <String, dynamic>{};

        if (data is Map) {
          formData.addAll(Map<String, dynamic>.from(data));
        }

        for (final file in files.entries) {
          formData[file.key] = await MultipartFile.fromFile(
            file.value.path,
            filename: file.value.path.split('/').last,
          );
        }

        response = await dio.post(url, data: FormData.fromMap(formData));
      } else {
        response = await dio.post(url, data: data);
      }

      debugPrint("✅ STATUS => ${response.statusCode}");
      debugPrint("📥 RESPONSE => ${response.data}");

      return handleResponse(response);
    } on DioException catch (e) {
      debugPrint("========== DIO ERROR ==========");
      debugPrint("URL        : ${e.requestOptions.uri}");
      debugPrint("METHOD     : ${e.requestOptions.method}");
      debugPrint("HEADERS    : ${e.requestOptions.headers}");
      debugPrint("REQUEST    : ${e.requestOptions.data}");
      debugPrint("STATUS     : ${e.response?.statusCode}");
      debugPrint("RESPONSE   : ${e.response?.data}");
      debugPrint("MESSAGE    : ${e.message}");
      debugPrint("===============================");

      throw DioExceptions.handle(e);
    }
  }

  // ==================== PUT ====================

  @override
  Future<Map<String, dynamic>> put(
    String url,
    dynamic data, {
    Map<String, File>? files,
  }) async {
    try {
      final token = SharedPreferencesHelper.getToken();

      if (token.isNotEmpty) {
        dio.options.headers["Authorization"] = "Bearer $token";
      } else {
        dio.options.headers.remove("Authorization");
      }

      Response response;

      if (files != null && files.isNotEmpty) {
        final formData = <String, dynamic>{};

        if (data is Map) {
          formData.addAll(Map<String, dynamic>.from(data));
        }

        for (final file in files.entries) {
          formData[file.key] = await MultipartFile.fromFile(
            file.value.path,
            filename: file.value.path.split('/').last,
          );
        }

        response = await dio.put(url, data: FormData.fromMap(formData));
      } else {
        response = await dio.put(url, data: jsonEncode(data ?? {}));
      }

      return handleResponse(response);
    } on DioException catch (e) {
      throw DioExceptions.handle(e);
    }
  }

  // ==================== PATCH ====================

  @override
  Future<Map<String, dynamic>> patch(String url, dynamic data) async {
    try {
      final token = SharedPreferencesHelper.getToken();

      if (token.isNotEmpty) {
        dio.options.headers["Authorization"] = "Bearer $token";
      } else {
        dio.options.headers.remove("Authorization");
      }

      final response = await dio.patch(url, data: jsonEncode(data ?? {}));

      return handleResponse(response);
    } on DioException catch (e) {
      throw DioExceptions.handle(e);
    }
  }

  // ==================== DELETE ====================

  @override
  Future<Map<String, dynamic>> delete(String url, {dynamic data}) async {
    try {
      final token = SharedPreferencesHelper.getToken();

      if (token.isNotEmpty) {
        dio.options.headers["Authorization"] = "Bearer $token";
      } else {
        dio.options.headers.remove("Authorization");
      }

      final response = await dio.delete(url, data: data);

      return handleResponse(response);
    } on DioException catch (e) {
      throw DioExceptions.handle(e);
    }
  }

  // ==================== RESPONSE ====================

  Map<String, dynamic> handleResponse(Response response) {
    final statusCode = response.statusCode;
    final data = response.data;

    switch (statusCode) {
      case 200:
      case 201:
        if (data is Map) {
          return Map<String, dynamic>.from(data);
        }

        return {"data": data};

      case 204:
        return {"data": {}};

      case 400:
        throw BadRequestException(_message(data));

      case 401:
      case 403:
        throw UnauthorisedException(_message(data));

      case 404:
        throw BadRequestException(_message(data));

      case 500:
        throw FetchDataException(_message(data));

      default:
        throw FetchDataException("Error : $statusCode");
    }
  }

  String _message(dynamic data) {
    if (data is Map && data["message"] != null) {
      return data["message"].toString();
    }

    return "Something went wrong";
  }
}
