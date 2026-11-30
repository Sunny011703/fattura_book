import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0D7A5F);
  static const Color primaryDark = Color(0xFF064E3B);
  static const Color primaryLight = Color(0xFF12A57C);
  static const Color background = Color(0xFFF7F6EF);
  static const Color darkBackground = Color(0xFF06231C);

  static const Color foreground = Color(0xFF0B2A22);
  static const Color darkForeground = Color(0xFFF5F0E0);

  static const Color mutedForeground = Color(0xFF5C6B62);
  static const Color darkMutedForeground = Color(0xFF9DB5A9);

  static const Color grey = Color(0xFF808080);
  static const Color greyLight = Color(0xFFB8B8B8);
  static const Color greyLighter = Color(0xFFD6D6D6);
  static const Color greyDark = Color(0xFF4A4A4A);
  static const Color greyDarker = Color(0xFF2F2F2F);

  static const Color darkGrey = Color(0xFF7A9188);
  static const Color darkGreyLight = Color(0xFFA8B8B1);
  static const Color darkGreyDark = Color(0xFF3F514A);


  static const Color card = Color(0xFFFFFFFF);
  static const Color darkCard = Color(0xFF0A3229);

  static const Color secondary = Color(0xFFE4F0EA);
  static const Color secondaryForeground = Color(0xFF064E3B);
  static const Color darkSecondary = Color(0xFF0F4436);

  static const Color muted = Color(0xFFEFEEE5);
  static const Color darkMuted = Color(0xFF0E3B30);

  static const Color accent = Color(0xFFF3E9CC);
  static const Color accentForeground = Color(0xFF6B5416);
  static const Color gold = Color(0xFFC9A84C);
  static const Color goldLight = Color(0xFFE3C167);

  static const Color info = Color(0xFF0F766E);
  static const Color infoLight = Color(0xFF5EEAD4);

  static const Color success = Color(0xFF0D7A5F);
  static const Color successLight = Color(0xFF34D399);


  static const Color warning = Color(0xFFC9A84C);
  static const Color warningLight = Color(0xFFE3C167);

  static const Color error = Color(0xFFC2410C);
  static const Color errorLight = Color(0xFFF87171);

  static const Color border = Color(0xFFE1DFD2);
  static const Color input = Color(0xFFE1DFD2);

  static const Color white = Colors.white;
  static const Color black = Colors.black;

  static Color primaryWithOpacity(double opacity) {
    return primary.withOpacity(opacity);
  }

  static Color goldWithOpacity(double opacity) {
    return gold.withOpacity(opacity);
  }

  static Color greyWithOpacity(double opacity) {
    return grey.withOpacity(opacity);
  }

  static Color blackWithOpacity(double opacity) {
    return Colors.black.withOpacity(opacity);
  }

  static Color whiteWithOpacity(double opacity) {
    return Colors.white.withOpacity(opacity);
  }
}