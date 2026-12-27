import 'package:flutter/widgets.dart';

/// 8dp spacing grid, 12dp card radius, and accessibility minimum sizes.
abstract final class AkSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  // Component minimums per SRS 13.1 & .agents/rules/ui.md
  static const double minTouchTarget = 48;
  static const double minCategoryTile = 96;
  static const double primaryButtonHeight = 52;

  // Radii
  static const double radiusSm = 8;
  static const double radiusCard = 12;
  static const double radiusPill = 999;

  // Screen padding
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: md,
  );
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
}
