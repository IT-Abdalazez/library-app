import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF1F4D3A);
  static const accent = Color(0xFFC98A2B);
  static const paper = Color(0xFFF8F9F6);
  static const spines = [primary, accent, Color(0xFF8C3B3B), Color(0xFF2F5D7C)];
}

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.accent),
    scaffoldBackgroundColor: AppColors.paper,
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.paper),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
