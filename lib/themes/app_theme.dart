import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF244C3A);
  static const Color darkGreen = Color(0xFF17382A);
  static const Color softGreen = Color(0xFFE9F0E6);

  static const Color gold = Color(0xFFB9924B);
  static const Color cream = Color(0xFFF8F4EC);
  static const Color warmWhite = Color(0xFFFFFDF9);

  static const Color textDark = Color(0xFF202820);
  static const Color textGrey = Color(0xFF6F736F);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
        primary: primaryGreen,
        secondary: gold,
        surface: warmWhite,
      ),
      fontFamily: 'Roboto',
    );
  }
}