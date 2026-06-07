import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Cores primárias
  static const Color primaryLight = Color(0xFF1565C0);
  static const Color onPrimaryLight = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF0F7FF);
  static const Color onBackgroundLight = Color(0xFF0D2137);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color onSurfaceLight = Color(0xFF1A2B4A);

  static const Color primaryDark = Color(0xFF4FC3F7);
  static const Color onPrimaryDark = Color(0xFF0D2137);
  static const Color backgroundDark = Color(0xFF0A1628);
  static const Color onBackgroundDark = Color(0xFFB3D9FF);
  static const Color surfaceDark = Color(0xFF122040);
  static const Color onSurfaceDark = Color(0xFFCFE4FF);

  // Cores de alerta
  static const Color alertGreen = Color(0xFF2E7D32);
  static const Color alertYellow = Color(0xFFF57F17);
  static const Color alertRed = Color(0xFFC62828);

  static const ColorScheme lightColors = ColorScheme(
    brightness: Brightness.light,
    primary: primaryLight,
    onPrimary: onPrimaryLight,
    secondary: Color(0xFF0288D1),
    onSecondary: onPrimaryLight,
    error: Colors.red,
    onError: Colors.white,
    surface: surfaceLight,
    onSurface: onSurfaceLight,
    background: backgroundLight,
    onBackground: onBackgroundLight,
  );

  static const ColorScheme darkColors = ColorScheme(
    brightness: Brightness.dark,
    primary: primaryDark,
    onPrimary: onPrimaryDark,
    secondary: Color(0xFF81D4FA),
    onSecondary: onPrimaryDark,
    error: Colors.redAccent,
    onError: Colors.black,
    surface: surfaceDark,
    onSurface: onSurfaceDark,
    background: backgroundDark,
    onBackground: onBackgroundDark,
  );

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: lightColors,
    scaffoldBackgroundColor: backgroundLight,
    fontFamily: 'Roboto',
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: darkColors,
    scaffoldBackgroundColor: backgroundDark,
    fontFamily: 'Roboto',
  );
}
