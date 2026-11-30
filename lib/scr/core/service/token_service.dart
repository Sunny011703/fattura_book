import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';

class TokenService {
  TokenService._();

  static String? _accessToken;
  static String? _refreshToken;

  static String? get accessToken => _accessToken;
  static String? get refreshToken => _refreshToken;

  static Future<void> init() async {
    _accessToken = SharedPreferencesHelper.getToken();
    _refreshToken = SharedPreferencesHelper.getRefreshToken();
    if (_accessToken!.isEmpty) {
      _accessToken = null;
    }

    if (_refreshToken!.isEmpty) {
      _refreshToken = null;
    }
  }
  static Future<void> setTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;

    await SharedPreferencesHelper.setToken(accessToken);
    await SharedPreferencesHelper.setRefreshToken(refreshToken);
  }

  static Future<void> updateAccessToken(String token) async {
    _accessToken = token;

    await SharedPreferencesHelper.setToken(token);
  }

  static Future<void> updateRefreshToken(String token) async {
    _refreshToken = token;

    await SharedPreferencesHelper.setRefreshToken(token);
  }
  static Future<void> updateTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    _accessToken = accessToken;
    _refreshToken = refreshToken;

    await SharedPreferencesHelper.setToken(accessToken);
    await SharedPreferencesHelper.setRefreshToken(refreshToken);
  }
  static Future<void> clear() async {
    _accessToken = null;
    _refreshToken = null;

    await SharedPreferencesHelper.removeToken();
    await SharedPreferencesHelper.removeRefreshToken();
  }

  static bool get isLoggedIn =>
      _accessToken != null && _accessToken!.isNotEmpty;
}