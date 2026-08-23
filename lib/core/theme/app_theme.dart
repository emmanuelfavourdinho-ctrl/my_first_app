import 'package:flutter/material.dart';

/// Connect's design tokens, in one place.
///
/// Why this file exists: right now colors are hardcoded as
/// Color.fromARGB(255, 255, 77, 101) in five different files. If we ever
/// want to change the brand color, that's five edits and an easy place to
/// miss one. Everything below is referenced from Theme.of(context) instead,
/// so it changes in exactly one place.
class AppColors {
  AppColors._();

  // Coral — primary brand color, used for the "transact" path
  // (Request service, Buy, primary CTAs in general).
  static const coral = Color(0xFFD85A30);
  static const coralLight = Color(0xFFFAECE7);
  static const coralDark = Color(0xFF993C1D);

  // Teal — trust and verification color. Never used for regular actions,
  // only for verified badges, ratings context, and "completed" states.
  static const teal = Color(0xFF0F6E56);
  static const tealLight = Color(0xFFE1F5EE);

  // Amber — ratings/stars only. Keep this one exclusive to star ratings
  // so it stays a recognizable signal rather than a generic accent.
  static const amber = Color(0xFFEF9F27);
  static const amberLight = Color(0xFFF4EED9);
  static const amberDark = Color(0xFF633806);

  // Purple — the "apply" path (jobs/internships), kept visually distinct
  // from coral's "transact" path so the color itself signals which
  // lifecycle a screen belongs to.
  static const purple = Color(0xFF534AB7);
  static const purpleLight = Color(0xFFEEEDFE);
  static const purpleDark = Color(0xFF3C3489);

  // Neutrals
  static const surface1 = Color(0xFFF7F5F3); // app background
  static const surface2 = Color(0xFFFFFFFF); // card background
  static const border = Color(0xFFE8E4E0);
  static const textPrimary = Color(0xFF1F1B18);
  static const textSecondary = Color(0xFF6B625B);
  static const textMuted = Color(0xFF9C948C);

  static const success = Color(0xFF639922); // "Available now" dot
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.surface1,
      colorScheme: const ColorScheme.light(
        primary: AppColors.coral,
        onPrimary: Colors.white,
        secondary: AppColors.teal,
        onSecondary: Colors.white,
        tertiary: AppColors.purple,
        onTertiary: Colors.white,
        surface: AppColors.surface2,
        onSurface: AppColors.textPrimary,
        error: Color(0xFFBA1A1A),
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.textPrimary),
        bodySmall: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        labelSmall: TextStyle(fontSize: 12, color: AppColors.textMuted),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface1,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.coral,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          side: const BorderSide(color: AppColors.border),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface2,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.coral, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface2,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
    );
  }
}
