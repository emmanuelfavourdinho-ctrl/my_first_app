import 'package:flutter/material.dart';

import 'connect_colors.dart';

/// Connect typography. ONE workhorse face — Inter — for all UI text:
/// clear hierarchy, comfortable line height, strong readability on
/// small Android screens, consistent weights. The distinctive,
/// editorial character the brand wants lives entirely in the wordmark
/// (see ConnectWordmark, which uses Playfair Display Italic) — not in
/// body copy, per "do not use giant text simply to look impressive."
class ConnectTypography {
  ConnectTypography._();

  static TextTheme buildTextTheme(ConnectColors colors) {
    return TextTheme(
      // display — used sparingly, large numerals/stats, hero moments.
      displayLarge: _interStyle(
        fontSize: 32, weight: FontWeight.w700, height: 1.15, color: colors.textPrimary,
      ),
      // headingLarge
      headlineSmall: _interStyle(
        fontSize: 22, weight: FontWeight.w700, height: 1.25, color: colors.textPrimary,
      ),
      // headingMedium
      titleLarge: _interStyle(
        fontSize: 18, weight: FontWeight.w700, height: 1.3, color: colors.textPrimary,
      ),
      // headingSmall
      titleMedium: _interStyle(
        fontSize: 15, weight: FontWeight.w600, height: 1.3, color: colors.textPrimary,
      ),
      // bodyLarge / bodyMedium / bodySmall
      bodyLarge: _interStyle(
        fontSize: 16, weight: FontWeight.w400, height: 1.5, color: colors.textPrimary,
      ),
      bodyMedium: _interStyle(
        fontSize: 14, weight: FontWeight.w400, height: 1.5, color: colors.textPrimary,
      ),
      bodySmall: _interStyle(
        fontSize: 13, weight: FontWeight.w400, height: 1.45, color: colors.textSecondary,
      ),
      // labelLarge / labelMedium
      labelLarge: _interStyle(
        fontSize: 14, weight: FontWeight.w600, height: 1.3, color: colors.textPrimary,
      ),
      labelMedium: _interStyle(
        fontSize: 12.5, weight: FontWeight.w600, height: 1.3, color: colors.textSecondary,
      ),
      // caption
      labelSmall: _interStyle(
        fontSize: 11, weight: FontWeight.w600, height: 1.3, letterSpacing: 0.3, color: colors.textTertiary,
      ),
    );
  }
}

/// Small helper so every style below is guaranteed to use the Inter
/// family without repeating `fontFamily: 'Inter'` everywhere.
TextStyle _interStyle({
  required double fontSize,
  required FontWeight weight,
  required double height,
  required Color color,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily: 'Inter',
    fontSize: fontSize,
    fontWeight: weight,
    height: height,
    color: color,
    letterSpacing: letterSpacing,
  );
}
