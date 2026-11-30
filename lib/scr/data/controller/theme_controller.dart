import 'package:fattura_book_new_15_aug/scr/core/service/shared_preferences.dart';
import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void loadTheme() {
    final savedTheme = SharedPreferencesHelper.getTheme();
    _themeMode = savedTheme == 'light' ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    if (isDark) {
      await setLightMode();
    } else {
      await setDarkMode();
    }
  }

  Future<void> setDarkMode() async {
    _themeMode = ThemeMode.dark;
    await SharedPreferencesHelper.setTheme('dark');
    notifyListeners();
  }

  Future<void> setLightMode() async {
    _themeMode = ThemeMode.light;
    await SharedPreferencesHelper.setTheme('light');
    notifyListeners();
  }
}