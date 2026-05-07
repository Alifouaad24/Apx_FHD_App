import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF0066CC);
  static const Color accent = Color(0xFFFFA000);

  static ThemeData light() {
    final base = ThemeData.light();
    return base.copyWith(
      primaryColor: primary,
      colorScheme: base.colorScheme.copyWith(primary: primary, secondary: accent),
      appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2, backgroundColor: primary),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          backgroundColor: primary,
          foregroundColor: Colors.white,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: primary)),
      ),
      cardTheme: base.cardTheme.copyWith(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 6),
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: primary)),
    );
  }
}
