import 'package:flutter/material.dart';

// All the app colours are kept here so every screen uses the same palette.
class AppColors {
  static const Color green = Color(0xFF1F5C4A); // main colour
  static const Color saffron = Color(0xFFF2A93B); // accent
  static const Color cream = Color(0xFFFFF8EC); // background
  static const Color ink = Color(0xFF1E2A26); // text
  static const Color grey = Color(0xFF6B756F); // secondary text
  static const Color red = Color(0xFFC8452D); // errors and favourites
}

ThemeData buildAppTheme() {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: AppColors.green,
    primary: AppColors.green,
    secondary: AppColors.saffron,
    surface: AppColors.cream,
    onSurface: AppColors.ink,
    error: AppColors.red,
  );

  OutlineInputBorder inputBorder(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  return ThemeData(
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppColors.cream,
    fontFamily: 'PlusJakartaSans', // bundled font, see pubspec.yaml
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.cream,
      surfaceTintColor: Colors.transparent,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      enabledBorder: inputBorder(const Color(0xFFE3DCCB)),
      focusedBorder: inputBorder(AppColors.green, 2),
      errorBorder: inputBorder(AppColors.red),
      focusedErrorBorder: inputBorder(AppColors.red, 2),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.saffron.withValues(alpha: 0.35),
    ),
  );
}
