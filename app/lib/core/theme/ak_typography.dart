import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ak_colors.dart';

/// Typography pairing Noto Sans (Latin) and Noto Sans Devanagari (mr / hi).
/// Body text is strictly >= 16sp for readability on small Android screens.
abstract final class AkTypography {
  static TextTheme buildTextTheme(Locale locale) {
    final isDevanagari =
        locale.languageCode == 'mr' || locale.languageCode == 'hi';
    final baseFont = isDevanagari
        ? GoogleFonts.notoSansDevanagariTextTheme()
        : GoogleFonts.notoSansTextTheme();

    final fallbackFamilies = isDevanagari
        ? <String>[
            GoogleFonts.notoSans().fontFamily ?? 'Noto Sans',
            'sans-serif',
          ]
        : <String>[
            GoogleFonts.notoSansDevanagari().fontFamily ??
                'Noto Sans Devanagari',
            'sans-serif',
          ];

    TextStyle applyStyle({
      required double size,
      required FontWeight weight,
      required double height,
      Color color = AkColors.textPrimary,
      double letterSpacing = 0,
    }) {
      return (baseFont.bodyMedium ?? const TextStyle()).copyWith(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: color,
        letterSpacing: letterSpacing,
        fontFamilyFallback: fallbackFamilies,
      );
    }

    return TextTheme(
      displaySmall: applyStyle(size: 28, weight: FontWeight.w700, height: 1.25),
      headlineMedium:
          applyStyle(size: 24, weight: FontWeight.w700, height: 1.28),
      headlineSmall:
          applyStyle(size: 20, weight: FontWeight.w700, height: 1.3),
      titleLarge: applyStyle(size: 20, weight: FontWeight.w600, height: 1.3),
      titleMedium: applyStyle(size: 18, weight: FontWeight.w600, height: 1.35),
      titleSmall: applyStyle(size: 16, weight: FontWeight.w600, height: 1.35),
      // Minimum 16sp body text across the app.
      bodyLarge: applyStyle(size: 17, weight: FontWeight.w400, height: 1.45),
      bodyMedium: applyStyle(size: 16, weight: FontWeight.w400, height: 1.45),
      bodySmall: applyStyle(
        size: 14,
        weight: FontWeight.w400,
        height: 1.4,
        color: AkColors.textSecondary,
      ),
      labelLarge: applyStyle(size: 16, weight: FontWeight.w600, height: 1.25),
      labelMedium: applyStyle(size: 14, weight: FontWeight.w600, height: 1.25),
      labelSmall: applyStyle(
        size: 13,
        weight: FontWeight.w500,
        height: 1.25,
        color: AkColors.textSecondary,
      ),
    );
  }
}
