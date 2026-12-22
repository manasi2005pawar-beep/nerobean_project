import 'package:flutter/material.dart';

class AppTheme {
  static const Color oliveGreen = Color(0xFF667A3E);
  static const Color darkOlive = Color(0xFF4F6130);
  static const Color lightOlive = Color(0xFFE8EDDD);
  static const Color background = Color(0xFFF8F8F3);
  static const Color cardWhite = Colors.white;
  static const Color textDark = Color(0xFF252820);
  static const Color textGrey = Color(0xFF73766B);

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: background,

    colorScheme: ColorScheme.fromSeed(
      seedColor: oliveGreen,
      brightness: Brightness.light,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: textDark,
      elevation: 0,
      centerTitle: false,
    ),

    cardTheme: CardThemeData(
      color: cardWhite,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: oliveGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    ),

    fontFamily: 'Arial',
  );
}
