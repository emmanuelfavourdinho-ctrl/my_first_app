import 'package:flutter/material.dart';

/// Connect's color tokens — Fresh Green + White + Soft Mint, per the
/// Phase 1 identity brief. Exposed as a [ThemeExtension] so any widget
/// can reach them via `Theme.of(context).extension<ConnectColors>()!`.
///
/// White stays the dominant canvas. Green is used intentionally, not
/// applied to every button/icon/card — mint provides subtle grouping
/// (section backgrounds, badges) rather than being a second accent
/// competing with green.
@immutable
class ConnectColors extends ThemeExtension<ConnectColors> {
  const ConnectColors({
    required this.primary,
    required this.primaryDark,
    required this.primaryLight,
    required this.mint,
    required this.mintSurface,
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textInverse,
    required this.border,
    required this.divider,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });

  final Color primary;
  final Color primaryDark;
  final Color primaryLight;

  final Color mint;
  final Color mintSurface;

  final Color background;
  final Color surface;
  final Color surfaceMuted;

  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textInverse;

  final Color border;
  final Color divider;

  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  /// Light — the primary, dominant Connect environment. White canvas,
  /// Fresh Green used with intent, Soft Mint for gentle grouping.
  static const light = ConnectColors(
    primary: Color(0xFF1FA463),
    primaryDark: Color(0xFF15804C),
    primaryLight: Color(0xFF4FC98A),
    mint: Color(0xFFDCF3E7),
    mintSurface: Color(0xFFF1FBF6),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFF6F8F7),
    textPrimary: Color(0xFF12181A),
    textSecondary: Color(0xFF5B6A66),
    textTertiary: Color(0xFF8C9895),
    textInverse: Color(0xFFFFFFFF),
    border: Color(0xFFE6EBE8),
    divider: Color(0xFFEDF1EF),
    success: Color(0xFF1FA463),
    warning: Color(0xFFB8860B),
    error: Color(0xFFD1483C),
    info: Color(0xFF3B6EA5),
  );

  /// Dark — same identity, intentional rather than an inverted light
  /// mode: near-black surfaces, green brought up in value for contrast.
  static const dark = ConnectColors(
    primary: Color(0xFF3FC183),
    primaryDark: Color(0xFF2D9F6A),
    primaryLight: Color(0xFF6FDA9E),
    mint: Color(0x293FC183),
    mintSurface: Color(0x143FC183),
    background: Color(0xFF101513),
    surface: Color(0xFF161C1A),
    surfaceMuted: Color(0xFF1C2320),
    textPrimary: Color(0xFFF1F5F3),
    textSecondary: Color(0xFFA7B3AF),
    textTertiary: Color(0xFF75817D),
    textInverse: Color(0xFF101513),
    border: Color(0xFF262E2B),
    divider: Color(0xFF202824),
    success: Color(0xFF3FC183),
    warning: Color(0xFFD9A441),
    error: Color(0xFFE0685C),
    info: Color(0xFF6FA3D8),
  );

  @override
  ConnectColors copyWith({
    Color? primary,
    Color? primaryDark,
    Color? primaryLight,
    Color? mint,
    Color? mintSurface,
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textInverse,
    Color? border,
    Color? divider,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
  }) {
    return ConnectColors(
      primary: primary ?? this.primary,
      primaryDark: primaryDark ?? this.primaryDark,
      primaryLight: primaryLight ?? this.primaryLight,
      mint: mint ?? this.mint,
      mintSurface: mintSurface ?? this.mintSurface,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textInverse: textInverse ?? this.textInverse,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
    );
  }

  @override
  ConnectColors lerp(ThemeExtension<ConnectColors>? other, double t) {
    if (other is! ConnectColors) return this;
    return ConnectColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      mint: Color.lerp(mint, other.mint, t)!,
      mintSurface: Color.lerp(mintSurface, other.mintSurface, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}
