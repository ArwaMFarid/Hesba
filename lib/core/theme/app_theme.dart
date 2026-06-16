import 'package:flutter/material.dart';
import 'package:hesba/core/theme/app_color.dart';

class AppTheme {
  AppTheme._();

  // Light Mode
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bgOffWhite,

      colorScheme: const ColorScheme.light(
        primary: AppColors.primarySage,
        onPrimary: Colors.white,
        secondary: AppColors.mutedGold,
        onSecondary: Colors.white,
        surface: Colors.white,
        onSurface: AppColors.textDark,
        error: Colors.redAccent,
      ),

      fontFamily: 'Arimo',
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.darkSage),
        headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textDark),
        bodyLarge: TextStyle(fontSize: 18, color: AppColors.textDark, height: 1.5),
        bodyMedium: TextStyle(fontSize: 15, color: AppColors.textSecondaryLight, height: 1.4),
      ),

      // ثيم الـ AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bgOffWhite,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textDark),
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark, fontFamily: 'Arimo'),
      ),

      // ثيم الـ Cards
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // ثيم الـ Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primarySage,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(200)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          elevation: 0,
        ),
      ),

      // ثيم الـ Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primarySage,
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}