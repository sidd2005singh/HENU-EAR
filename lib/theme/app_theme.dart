import 'package:flutter/material.dart';

class AppTheme {
  static const Color sage = Color(0xFFA5AE79);
  static const Color cream = Color(0xFFEEE9E9);
  static const Color rose = Color(0xFFCE8596);
  static const Color beige = Color(0xFFDEC0B2);
  static const Color lavender = Color(0xFFBDC1D0);
  static const Color darkText = Color(0xFF2C3E50);
  static const Color lightText = Color(0xFF7F8C8D);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: sage,
        secondary: rose,
        surface: cream,
        background: cream,
      ),
      scaffoldBackgroundColor: cream,
      appBarTheme: AppBarTheme(
        backgroundColor: cream,
        foregroundColor: sage,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: rose,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}