import 'package:flutter/material.dart';

/// Kulampo colors: purple, colorful and young.
class AppTheme {
  static const Color purple = Color(0xFF7B2FF7);
  static const Color pink = Color(0xFFFF3D8B);
  static const Color yellow = Color(0xFFFFC93C);

  static ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      primary: purple,
      secondary: pink,
      tertiary: yellow,
      brightness: Brightness.light,
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: purple,
      secondary: pink,
      tertiary: yellow,
      brightness: Brightness.dark,
    ),
  );
}
