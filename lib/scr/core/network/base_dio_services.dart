import 'dart:io';

abstract class BaseDioServices {
  Future<Map<String, dynamic>> get(String url, {Map<String, dynamic>? queryParameters});
  Future<Map<String, dynamic>> post(String url, dynamic data, {Map<String, File>? files});
  Future<Map<String, dynamic>> put(String url, dynamic data, {Map<String, File>? files});
  Future<Map<String, dynamic>> patch(String url, dynamic data);
  Future<Map<String, dynamic>> delete(String url, {dynamic data});
}