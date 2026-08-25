import 'package:flutter/material.dart';

import 'connect_colors.dart';
import 'connect_radius.dart';
import 'connect_typography.dart';

/// Builds Connect's light and dark [ThemeData] from the token files.
/// Screens and widgets should never construct colors or text styles
/// ad hoc — always through [ConnectColors] / [ConnectTypography].
class ConnectTheme {
  ConnectTheme._();

  static ThemeData light() => _build(ConnectColors.light, Brightness.light);

  static ThemeData dark() => _build(ConnectColors.dark, Brightness.dark);

  static ThemeData _build(ConnectColors colors, Brightness brightness) {
    final textTheme = ConnectTypography.buildTextTheme(colors);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: brightness,
    ).copyWith(
      primary: colors.primary,
      onPrimary: colors.textInverse,
      secondary: colors.mint,
      onSecondary: colors.primaryDark,
      error: colors.error,
      onError: colors.textInverse,
      surface: colors.surface,
      onSurface: colors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      canvasColor: colors.background,
      colorScheme: colorScheme,
      textTheme: textTheme,
      extensions: [colors],
      splashFactory: InkRipple.splashFactory,
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceMuted,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: textTheme.bodyLarge?.copyWith(color: colors.textTertiary),
        border: OutlineInputBorder(
          borderRadius: ConnectRadius.mediumRadius,
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ConnectRadius.mediumRadius,
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ConnectRadius.mediumRadius,
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      drawerTheme: DrawerThemeData(backgroundColor: colors.surface),
      iconTheme: IconThemeData(color: colors.textPrimary),
    );
  }
}
