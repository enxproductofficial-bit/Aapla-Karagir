import 'package:flutter/material.dart';

/// Design system color tokens for Aapla Karagir (Phase 1 MVP).
/// Verified for WCAG 2.1 AA contrast ratios.
abstract final class AkColors {
  // Brand
  /// Primary deep blue — use white (#FFFFFF) text on top (~8.3:1).
  static const Color primary = Color(0xFF1B4F8A);
  static const Color primaryDark = Color(0xFF133A66);
  static const Color primaryTint = Color(0xFFEAF1F8);

  /// Warm saffron accent — ALWAYS use dark text (#1A1A1A) on top (~7.1:1).
  static const Color accent = Color(0xFFE8871E);
  static const Color accentTint = Color(0xFFFDF0DF);
  static const Color onAccent = Color(0xFF1A1A1A);

  // Semantic
  static const Color success = Color(0xFF1E7D4F);
  static const Color successTint = Color(0xFFE8F5EE);
  static const Color error = Color(0xFFB3261E);
  static const Color errorTint = Color(0xFFFBECEB);
  static const Color warning = Color(0xFF8A4F00);
  static const Color warningTint = Color(0xFFFFF3E0);
  static const Color info = Color(0xFF1B4F8A);
  static const Color infoTint = Color(0xFFEAF1F8);

  // Neutrals
  static const Color background = Color(0xFFFAF8F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF1EDE6);
  static const Color border = Color(0xFFD9D4CC);
  static const Color borderStrong = Color(0xFF8C857B);
  static const Color skeletonBase = Color(0xFFE7E2DA);
  static const Color skeletonHighlight = Color(0xFFF5F2EC);

  // Text
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF4F4B45);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color disabledBg = Color(0xFFE2DDD6);
  static const Color disabledText = Color(0xFF6B655E);
}
