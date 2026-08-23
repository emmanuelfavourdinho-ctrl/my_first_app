import 'package:flutter/material.dart';

/// Connect's color tokens, exposed as a [ThemeExtension] so any widget
/// can reach them via `Theme.of(context).extension<ConnectColors>()!`.
///
/// Two fixed instances are provided — [ConnectColors.light] and
/// [ConnectColors.dark] — matching the palettes defined in the Connect
/// Design Bible. Do not hardcode colors in widgets; always go through
/// these tokens so light/dark and future re-theming stay consistent.
@immutable
class ConnectColors extends ThemeExtension<ConnectColors> {
  const ConnectColors({
    required this.brandPrimary,
    required this.brandPrimaryPressed,
    required this.brandPrimarySoft,
    required this.brandPrimarySubtle,
    required this.accent,
    required this.accentSoft,
    required this.bgPrimary,
    required this.bgSecondary,
    required this.bgTertiary,
    required this.surfacePrimary,
    required this.surfaceSecondary,
    required this.surfaceElevated,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textInverse,
    required this.borderSubtle,
    required this.borderDefault,
    required this.borderStrong,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.error,
    required this.info,
  });

  final Color brandPrimary;
  final Color brandPrimaryPressed;
  final Color brandPrimarySoft;
  final Color brandPrimarySubtle;

  final Color accent;
  final Color accentSoft;

  final Color bgPrimary;
  final Color bgSecondary;
  final Color bgTertiary;

  final Color surfacePrimary;
  final Color surfaceSecondary;
  final Color surfaceElevated;

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textInverse;

  final Color borderSubtle;
  final Color borderDefault;
  final Color borderStrong;

  final Color success;
  final Color successSoft;
  final Color warning;
  final Color error;
  final Color info;

  /// Light mode — the primary Connect discovery environment.
  static const light = ConnectColors(
    brandPrimary: Color(0xFF1B4B43),
    brandPrimaryPressed: Color(0xFF123830),
    brandPrimarySoft: Color(0xFFDCEAE6),
    brandPrimarySubtle: Color(0xFFF1F6F4),
    accent: Color(0xFFC98A3B),
    accentSoft: Color(0xFFF5E6D3),
    bgPrimary: Color(0xFFFBFAF7),
    bgSecondary: Color(0xFFF3F1EA),
    bgTertiary: Color(0xFFEAE7DD),
    surfacePrimary: Color(0xFFFFFFFF),
    surfaceSecondary: Color(0xFFF8F7F2),
    surfaceElevated: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF16211D),
    textSecondary: Color(0xFF5C6B64),
    textTertiary: Color(0xFF8B968F),
    textDisabled: Color(0xFFB7BFB9),
    textInverse: Color(0xFFFFFFFF),
    borderSubtle: Color(0xFFE9E5DA),
    borderDefault: Color(0xFFDBD6C8),
    borderStrong: Color(0xFFB9B3A0),
    success: Color(0xFF2E7D5B),
    successSoft: Color(0xFFE1F0E7),
    warning: Color(0xFFB8860B),
    error: Color(0xFFC0453A),
    info: Color(0xFF3B6EA5),
  );

  /// Dark mode — intentional, not an inverted light mode.
  static const dark = ConnectColors(
    brandPrimary: Color(0xFF4CB79A),
    brandPrimaryPressed: Color(0xFF3B9C82),
    brandPrimarySoft: Color(0x294CB79A),
    brandPrimarySubtle: Color(0x144CB79A),
    accent: Color(0xFFE0A85C),
    accentSoft: Color(0x24E0A85C),
    bgPrimary: Color(0xFF0F1613),
    bgSecondary: Color(0xFF141B18),
    bgTertiary: Color(0xFF1A211D),
    surfacePrimary: Color(0xFF182019),
    surfaceSecondary: Color(0xFF1C2420),
    surfaceElevated: Color(0xFF1F2822),
    textPrimary: Color(0xFFF1F4F2),
    textSecondary: Color(0xFFA7B2AB),
    textTertiary: Color(0xFF748079),
    textDisabled: Color(0xFF4B5650),
    textInverse: Color(0xFF0F1613),
    borderSubtle: Color(0xFF242D28),
    borderDefault: Color(0xFF2E3832),
    borderStrong: Color(0xFF43524A),
    success: Color(0xFF4CB79A),
    successSoft: Color(0x244CB79A),
    warning: Color(0xFFD9A441),
    error: Color(0xFFE0685C),
    info: Color(0xFF6FA3D8),
  );

  @override
  ConnectColors copyWith({
    Color? brandPrimary,
    Color? brandPrimaryPressed,
    Color? brandPrimarySoft,
    Color? brandPrimarySubtle,
    Color? accent,
    Color? accentSoft,
    Color? bgPrimary,
    Color? bgSecondary,
    Color? bgTertiary,
    Color? surfacePrimary,
    Color? surfaceSecondary,
    Color? surfaceElevated,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textInverse,
    Color? borderSubtle,
    Color? borderDefault,
    Color? borderStrong,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? error,
    Color? info,
  }) {
    return ConnectColors(
      brandPrimary: brandPrimary ?? this.brandPrimary,
      brandPrimaryPressed: brandPrimaryPressed ?? this.brandPrimaryPressed,
      brandPrimarySoft: brandPrimarySoft ?? this.brandPrimarySoft,
      brandPrimarySubtle: brandPrimarySubtle ?? this.brandPrimarySubtle,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      bgPrimary: bgPrimary ?? this.bgPrimary,
      bgSecondary: bgSecondary ?? this.bgSecondary,
      bgTertiary: bgTertiary ?? this.bgTertiary,
      surfacePrimary: surfacePrimary ?? this.surfacePrimary,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textInverse: textInverse ?? this.textInverse,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      borderDefault: borderDefault ?? this.borderDefault,
      borderStrong: borderStrong ?? this.borderStrong,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
    );
  }

  @override
  ConnectColors lerp(ThemeExtension<ConnectColors>? other, double t) {
    if (other is! ConnectColors) return this;
    return ConnectColors(
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t)!,
      brandPrimaryPressed: Color.lerp(
        brandPrimaryPressed,
        other.brandPrimaryPressed,
        t,
      )!,
      brandPrimarySoft: Color.lerp(
        brandPrimarySoft,
        other.brandPrimarySoft,
        t,
      )!,
      brandPrimarySubtle: Color.lerp(
        brandPrimarySubtle,
        other.brandPrimarySubtle,
        t,
      )!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      bgPrimary: Color.lerp(bgPrimary, other.bgPrimary, t)!,
      bgSecondary: Color.lerp(bgSecondary, other.bgSecondary, t)!,
      bgTertiary: Color.lerp(bgTertiary, other.bgTertiary, t)!,
      surfacePrimary: Color.lerp(surfacePrimary, other.surfacePrimary, t)!,
      surfaceSecondary: Color.lerp(
        surfaceSecondary,
        other.surfaceSecondary,
        t,
      )!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}
