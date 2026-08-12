/// Central design tokens for spacing and radii (from DESIGN.md).
class AppDimensions {
  AppDimensions._();

  // ── Radius ────────────────────────────────────────────────────────────
  static const double radiusSm = 4; // 0.25rem
  static const double radiusDefault = 8; // 0.5rem
  static const double radiusMd = 12; // 0.75rem
  static const double radiusLg = 16; // 1rem
  static const double radiusXl = 24; // 1.5rem
  static const double radiusPill = 9999; // fully rounded (2rem buttons)

  // ── Spacing (8px base unit) ───────────────────────────────────────────
  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 16;
  static const double spacingLg = 24;
  static const double spacingXl = 32;
  static const double spacingXxl = 48;
  static const double spacingXxxl = 64;

  // ── Layout ────────────────────────────────────────────────────────────
  static const double containerMaxWidth = 1200;
  static const double gutter = 24;
  static const double sectionGap = 120;
  static const double cardPadding = 32;
  static const double elementGap = 16;

  // ── Component-specific ────────────────────────────────────────────────
  static const double navHeight = 72;
  static const double inputRadius = 8; // 0.5rem
  static const double buttonRadius = 32; // 2rem pill
  static const double progressBarHeight = 10;
}
