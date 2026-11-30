import 'package:dio/dio.dart';
import 'package:fattura_book_new_15_aug/scr/core/service/token_service.dart';

class DioInterceptor extends Interceptor {
  final Dio dio;

  DioInterceptor(this.dio);

  bool _isRefreshing = false;

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler) {
    final token = TokenService.accessToken;

    if (token != null && token.isNotEmpty) {
      options.headers["Authorization"] = "Bearer $token";
    }

    options.headers["Content-Type"] = "application/json";
    options.headers["X-Device-Type"] = "mobile";

    print("🌍 ${options.method} => ${options.uri}");
    print("🔑 Token => $token");
    print("📤 HEADER => ${options.headers}");
    print("📤 BODY => ${options.data}");

    handler.next(options);
  }

  @override
  void onResponse(
      Response response,
      ResponseInterceptorHandler handler,
      ) {
    print("✅ STATUS => ${response.statusCode}");
    print("📥 RESPONSE => ${response.data}");

    handler.next(response);
  }

  // @override
  // Future<void> onError(
  //     DioException err,
  //     ErrorInterceptorHandler handler,
  //     ) async {
  //   final request = err.requestOptions;
  //
  //   if (err.response?.statusCode == 401 &&
  //       !_isRefreshing &&
  //       !request.path.contains("/refreshAccessToken")) {
  //     _isRefreshing = true;
  //
  //     try {
  //       final newAccessToken = await _refreshToken();
  //
  //       request.headers["Authorization"] = "Bearer $newAccessToken";
  //
  //       final response = await dio.fetch(request);
  //
  //       _isRefreshing = false;
  //
  //       return handler.resolve(response);
  //     } catch (e) {
  //       _isRefreshing = false;
  //
  //       print("❌ Refresh Token Failed => $e");
  //
  //       await TokenService.clear();
  //
  //       return handler.next(err);
  //     }
  //   }
  //
  //   handler.next(err);
  // }

  // Future<String> _refreshToken() async {
  //   print("🔄 Calling Refresh Token API");
  //
  //   final refreshDio = Dio(
  //     BaseOptions(
  //       connectTimeout: const Duration(seconds: 60),
  //       receiveTimeout: const Duration(seconds: 60),
  //       headers: {
  //         "Content-Type": "application/json",
  //         "X-Device-Type": "mobile",
  //       },
  //     ),
  //   );
  //
  //   final response = await refreshDio.post(
  //     ApiEndpoints.refreshAccessTokenUrl,
  //     data: {
  //       "refreshToken": TokenService.refreshToken,
  //     },
  //   );
  //
  //   print("✅ Refresh Response => ${response.data}");
  //
  //   final json = response.data is String
  //       ? jsonDecode(response.data)
  //       : Map<String, dynamic>.from(response.data);
  //
  //   if (json["status"] != "1") {
  //     throw Exception(json["message"] ?? "Refresh Token Failed");
  //   }
  //
  //   final data = Map<String, dynamic>.from(json["data"]);
  //
  //   final accessToken = data["accessToken"]?.toString() ?? "";
  //   final refreshToken = data["refreshToken"]?.toString() ?? "";
  //
  //   if (accessToken.isEmpty) {
  //     throw Exception("Access Token Missing");
  //   }
  //
  //   await TokenService.setTokens(
  //     accessToken: accessToken,
  //     refreshToken: refreshToken,
  //   );
  //
  //   print("✅ New Token Saved");
  //
  //   return accessToken;
  // }
}