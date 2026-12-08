import 'package:flutter/material.dart';

class AppTheme {
  static const navy = Color(0xFF101B35);
  static const blue = Color(0xFF287BFF);
  static const gold = Color(0xFFD9B76E);
  static const surface = Color(0xFF192744);

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: navy,
    colorScheme: const ColorScheme.dark(
      primary: blue,
      secondary: gold,
      surface: surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardTheme(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    useMaterial3: true,
  );
}
