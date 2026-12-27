import 'package:flutter/material.dart';
import 'ak_colors.dart';
import 'ak_spacing.dart';
import 'ak_typography.dart';

/// Builds the warm, high-contrast Material 3 theme for Aapla Karagir.
abstract final class AkTheme {
  static ThemeData light(Locale locale) {
    final textTheme = AkTypography.buildTextTheme(locale);
    final colorScheme = const ColorScheme.light(
      primary: AkColors.primary,
      onPrimary: AkColors.textOnDark,
      primaryContainer: AkColors.primaryTint,
      onPrimaryContainer: AkColors.primaryDark,
      secondary: AkColors.accent,
      onSecondary: AkColors.onAccent,
      secondaryContainer: AkColors.accentTint,
      onSecondaryContainer: AkColors.textPrimary,
      error: AkColors.error,
      onError: AkColors.textOnDark,
      errorContainer: AkColors.errorTint,
      onErrorContainer: AkColors.error,
      surface: AkColors.surface,
      onSurface: AkColors.textPrimary,
      onSurfaceVariant: AkColors.textSecondary,
      outline: AkColors.borderStrong,
      outlineVariant: AkColors.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AkColors.background,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AkColors.surface,
        foregroundColor: AkColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 1,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: AkColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          side: const BorderSide(color: AkColors.border),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AkColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AkColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AkSpacing.md,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          borderSide: const BorderSide(color: AkColors.borderStrong),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          borderSide: const BorderSide(color: AkColors.borderStrong),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          borderSide: const BorderSide(color: AkColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          borderSide: const BorderSide(color: AkColors.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          borderSide: const BorderSide(color: AkColors.error, width: 2),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AkColors.textSecondary),
        errorStyle: textTheme.bodySmall?.copyWith(
          color: AkColors.error,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(AkSpacing.minTouchTarget, AkSpacing.primaryButtonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          ),
          elevation: 0,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(AkSpacing.minTouchTarget, AkSpacing.minTouchTarget),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AkSpacing.radiusCard),
          ),
          side: const BorderSide(color: AkColors.primary, width: 1.5),
          foregroundColor: AkColors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(AkSpacing.minTouchTarget, AkSpacing.minTouchTarget),
          foregroundColor: AkColors.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AkColors.surfaceMuted,
        labelStyle: textTheme.labelMedium!,
        side: const BorderSide(color: AkColors.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AkSpacing.radiusPill),
        ),
      ),
    );
  }
}
