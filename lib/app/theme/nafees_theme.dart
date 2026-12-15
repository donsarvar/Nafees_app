import 'package:flutter/material.dart';

import 'nafees_tokens.dart';

abstract final class NafeesTypography {
  static const String displayFontFamily = 'CormorantGaramond';
  static const String sansFontFamily = 'Manrope';
  static const List<String> sansFallback = ['CormorantGaramond', 'sans-serif'];

  static TextStyle display({
    double fontSize = 28,
    FontWeight fontWeight = FontWeight.w600,
    FontStyle fontStyle = FontStyle.normal,
    double? height,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: displayFontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextStyle sans({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    double? height,
    double? letterSpacing,
    Color? color,
  }) {
    return TextStyle(
      fontFamily: sansFontFamily,
      fontFamilyFallback: sansFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }
}

abstract final class NafeesTheme {
  static ThemeData light() => _build(NafeesColors.light, Brightness.light);

  static ThemeData dark() => _build(NafeesColors.dark, Brightness.dark);

  static ThemeData _build(NafeesColors colors, Brightness brightness) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.primaryForeground,
      secondary: colors.secondary,
      onSecondary: colors.secondaryForeground,
      error: colors.destructive,
      onError: colors.destructiveForeground,
      surface: colors.card,
      onSurface: colors.foreground,
      surfaceContainerLowest: colors.popover,
      surfaceContainerLow: colors.background,
      surfaceContainer: colors.muted,
      surfaceContainerHigh: colors.secondary,
      outline: colors.border,
      outlineVariant: colors.input,
    );

    final baseTextTheme = TextTheme(
      displayLarge: NafeesTypography.display(
        fontSize: 46,
        height: 0.98,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
      headlineMedium: NafeesTypography.display(
        fontSize: 28,
        height: 1.05,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
      titleLarge: NafeesTypography.display(
        fontSize: 24,
        height: 1.2,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
      titleMedium: NafeesTypography.sans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: colors.foreground,
      ),
      bodyLarge: NafeesTypography.sans(
        fontSize: 14,
        height: 1.6,
        color: colors.foreground,
      ),
      bodyMedium: NafeesTypography.sans(
        fontSize: 13,
        height: 1.55,
        color: colors.mutedForeground,
      ),
      bodySmall: NafeesTypography.sans(
        fontSize: 12,
        height: 1.4,
        color: colors.mutedForeground,
      ),
      labelLarge: NafeesTypography.sans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: colors.primary,
      ),
      labelSmall: NafeesTypography.sans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: colors.mutedForeground,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.background,
      fontFamily: NafeesTypography.sansFontFamily,
      textTheme: baseTextTheme,
      dividerColor: colors.border,
      extensions: [colors],
      iconTheme: IconThemeData(color: colors.primary, size: 18),
      splashFactory: InkSparkle.splashFactory,
    );
  }
}
