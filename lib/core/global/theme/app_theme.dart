import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  // ─── Dark Theme ───────────────────────────────────────────
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    primaryColor: AppColors.darkPrimary,

    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      surface: AppColors.darkSurface,
      onPrimary: AppColors.darkText,
      onSurface: AppColors.darkText,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBackground,
      foregroundColor: AppColors.darkText,
      elevation: 0,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkBottomNav,
      selectedItemColor: AppColors.darkPrimary,
      unselectedItemColor: AppColors.darkSubText,
    ),

    cardColor: AppColors.darkCard,

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.darkText),
      bodyMedium: TextStyle(color: AppColors.darkSubText),
      titleLarge: TextStyle(color: AppColors.darkText, fontWeight: FontWeight.bold),
    ),

    iconTheme: const IconThemeData(color: AppColors.darkIcon),
  );

  // ─── Light Theme ──────────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    primaryColor: AppColors.lightPrimary,

    colorScheme: const ColorScheme.light(
      primary: AppColors.lightPrimary,
      surface: AppColors.lightSurface,
      onPrimary: AppColors.lightText,
      onSurface: AppColors.lightText,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightBackground,
      foregroundColor: AppColors.lightText,
      elevation: 0,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.lightBottomNav,
      selectedItemColor: AppColors.lightPrimary,
      unselectedItemColor: AppColors.lightSubText,
    ),

    cardColor: AppColors.lightCard,

    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.lightText),
      bodyMedium: TextStyle(color: AppColors.lightSubText),
      titleLarge: TextStyle(color: AppColors.lightText, fontWeight: FontWeight.bold),
    ),

    iconTheme: const IconThemeData(color: AppColors.lightIcon),
  );
}
