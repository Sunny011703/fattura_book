import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  SharedPreferencesHelper._();

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static const String _themeKey = 'app_theme';
  static const String _token = 'auth_token';
  static const String _refreshToken = 'refresh_token';
  static const String _userId = 'user_id';

  static Future<bool> setTheme(String theme) async {
    return await _prefs.setString(_themeKey, theme);
  }

  static String getTheme() {
    return _prefs.getString(_themeKey) ?? 'dark';
  }

  static bool isDarkTheme() {
    return getTheme() == 'dark';
  }

  static Future<bool> removeTheme() async {
    return await _prefs.remove(_themeKey);
  }

  static Future<bool> setToken(String token) async {
    return await _prefs.setString(_token, token);
  }

  static String getToken() {
    return _prefs.getString(_token) ?? '';
  }

  static Future<bool> removeToken() async {
    return await _prefs.remove(_token);
  }

  static Future<bool> setRefreshToken(String token) async {
    return await _prefs.setString(_refreshToken, token);
  }

  static String getRefreshToken() {
    return _prefs.getString(_refreshToken) ?? '';
  }

  static Future<bool> removeRefreshToken() async {
    return await _prefs.remove(_refreshToken);
  }

  static Future<bool> setUserId(String userId) async {
    return await _prefs.setString(_userId, userId);
  }

  static String getUserId() {
    return _prefs.getString(_userId) ?? '';
  }

  static Future<bool> removeUserId() async {
    return await _prefs.remove(_userId);
  }

  static Future<bool> clearAll() async {
    return await _prefs.clear();
  }
}