import 'package:flutter/material.dart';

import 'connect_colors.dart';
import 'connect_radius.dart';
import 'connect_typography.dart';

/// Builds Connect's light and dark [ThemeData].
///
/// This is the single place that wires the token files (colors,
/// typography, radius) into a Flutter [ThemeData] — screens and
/// widgets should never construct colors or text styles ad hoc.
class ConnectTheme {
  ConnectTheme._();

  static ThemeData light() => _build(ConnectColors.light, Brightness.light);

  static ThemeData dark() => _build(ConnectColors.dark, Brightness.dark);

  static ThemeData _build(ConnectColors colors, Brightness brightness) {
    final textTheme = ConnectTypography.buildTextTheme(colors);

    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: colors.brandPrimary,
          brightness: brightness,
        ).copyWith(
          primary: colors.brandPrimary,
          onPrimary: colors.textInverse,
          secondary: colors.accent,
          onSecondary: colors.textInverse,
          error: colors.error,
          onError: colors.textInverse,
          surface: colors.surfacePrimary,
          onSurface: colors.textPrimary,
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgPrimary,
      canvasColor: colors.bgPrimary,
      colorScheme: colorScheme,
      textTheme: textTheme,
      extensions: [colors],
      splashFactory: InkRipple.splashFactory,
      dividerTheme: DividerThemeData(
        color: colors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.bgPrimary,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surfaceSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyLarge?.copyWith(color: colors.textTertiary),
        border: OutlineInputBorder(
          borderRadius: ConnectRadius.mdRadius,
          borderSide: BorderSide(color: colors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: ConnectRadius.mdRadius,
          borderSide: BorderSide(color: colors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: ConnectRadius.mdRadius,
          borderSide: BorderSide(color: colors.brandPrimary, width: 1.5),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.brandPrimary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
    );
  }
}
