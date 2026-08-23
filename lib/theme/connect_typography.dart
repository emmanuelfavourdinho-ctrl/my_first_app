import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'connect_colors.dart';

/// Connect typography.
///
/// One display face used with restraint (Fraunces — warm, human,
/// gives names and headings some personality) and one workhorse body
/// face (Inter — excellent readability, strong numerals, wide
/// language support for names and local place names).
class ConnectTypography {
  ConnectTypography._();

  /// Builds a [TextTheme] wired to Connect's type scale, with colors
  /// resolved for the given [colors] (light or dark).
  ///
  /// Maps the Design Bible's tokens onto Flutter's TextTheme slots:
  /// displayLarge/Medium, headlineSmall (headingLarge), titleLarge
  /// (headingMedium), titleMedium (headingSmall), bodyLarge/Medium/Small,
  /// labelLarge/Medium/Small.
  static TextTheme buildTextTheme(ConnectColors colors) {
    return TextTheme(
      displayLarge: GoogleFonts.fraunces(
        fontSize: 34,
        fontWeight: FontWeight.w600,
        height: 1.12,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      displayMedium: GoogleFonts.fraunces(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.16,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      headlineSmall: GoogleFonts.fraunces(
        fontSize: 21,
        fontWeight: FontWeight.w600,
        height: 1.25,
        color: colors.textPrimary,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: colors.textPrimary,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colors.textPrimary,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: colors.textSecondary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textPrimary,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: colors.textSecondary,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: 0.3,
        color: colors.textSecondary,
      ),
    );
  }

  /// Caption style for tertiary metadata (distances, timestamps).
  /// Not a default Flutter TextTheme slot, so it's exposed separately.
  static TextStyle caption(ConnectColors colors) => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.4,
    color: colors.textTertiary,
  );
}
