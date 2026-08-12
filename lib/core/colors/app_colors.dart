import 'package:flutter/material.dart';

/// Central color palette for the "Neon Nebula" design system.
/// All colors from DESIGN.md are defined here — never hardcode colors in widgets.
class AppColors {
  AppColors._();

  // ── Deep Space neutrals ────────────────────────────────────────────────
  static const Color background = Color(0xFF10131A);
  static const Color surface = Color(0xFF10131A);
  static const Color surfaceDim = Color(0xFF10131A);
  static const Color surfaceBright = Color(0xFF363940);
  static const Color surfaceContainerLowest = Color(0xFF0B0E14);
  static const Color surfaceContainerLow = Color(0xFF191C22);
  static const Color surfaceContainer = Color(0xFF1D2026);
  static const Color surfaceContainerHigh = Color(0xFF272A31);
  static const Color surfaceContainerHighest = Color(0xFF32353C);
  static const Color surfaceVariant = Color(0xFF32353C);

  static const Color onSurface = Color(0xFFE1E2EB);
  static const Color onSurfaceVariant = Color(0xFFBCC8D1);
  static const Color inverseSurface = Color(0xFFE1E2EB);
  static const Color inverseOnSurface = Color(0xFF2E3037);

  static const Color outline = Color(0xFF86929A);
  static const Color outlineVariant = Color(0xFF3D484F);
  static const Color surfaceTint = Color(0xFF75D1FF);

  // ── Primary (Cyan) ────────────────────────────────────────────────────
  static const Color primary = Color(0xFF92D9FF);
  static const Color onPrimary = Color(0xFF003548);
  static const Color primaryContainer = Color(0xFF00C2FF);
  static const Color onPrimaryContainer = Color(0xFF004C66);
  static const Color inversePrimary = Color(0xFF006688);
  static const Color primaryFixed = Color(0xFFC2E8FF);
  static const Color primaryFixedDim = Color(0xFF75D1FF);
  static const Color onPrimaryFixed = Color(0xFF001E2B);
  static const Color onPrimaryFixedVariant = Color(0xFF004D67);

  // ── Secondary (Purple) ────────────────────────────────────────────────
  static const Color secondary = Color(0xFFD6BAFF);
  static const Color onSecondary = Color(0xFF430089);
  static const Color secondaryContainer = Color(0xFF610FBF);
  static const Color onSecondaryContainer = Color(0xFFCBA9FF);
  static const Color secondaryFixed = Color(0xFFECDCFF);
  static const Color secondaryFixedDim = Color(0xFFD6BAFF);
  static const Color onSecondaryFixed = Color(0xFF280057);
  static const Color onSecondaryFixedVariant = Color(0xFF5F07BC);

  // ── Tertiary (Lime) ───────────────────────────────────────────────────
  static const Color tertiary = Color(0xFF9DE429);
  static const Color onTertiary = Color(0xFF213600);
  static const Color tertiaryContainer = Color(0xFF84C700);
  static const Color onTertiaryContainer = Color(0xFF314E00);
  static const Color tertiaryFixed = Color(0xFFAEF83E);
  static const Color tertiaryFixedDim = Color(0xFF94DA1C);
  static const Color onTertiaryFixed = Color(0xFF111F00);
  static const Color onTertiaryFixedVariant = Color(0xFF324F00);

  // ── System / error (vibrant magenta per brand rules) ─────────────────
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);
  static const Color neonMagenta = Color(0xFFFF2E63);

  // ── Glassmorphism helpers ─────────────────────────────────────────────
  /// Level 2 container surface (#13171F at 80% opacity).
  static const Color glass = Color(0xCC13171F);

  /// Level 2 container surface, slightly more opaque.
  static const Color glassStrong = Color(0xE613171F);

  /// 1px border at low opacity (white at 8%).
  static const Color border = Color(0x14FFFFFF);

  /// White at 12% — used on hover states.
  static const Color borderHover = Color(0x1FFFFFFF);

  // ── Light-mode palette (Neon Nebula light variant) ────────────────────
  static const Color lightBackground = Color(0xFFEEF2F8);
  static const Color lightSurface = Color(0xFFF8FAFD);
  static const Color lightSurfaceContainerLow = Color(0xFFF1F4F9);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF141A23);
  static const Color lightOnSurfaceVariant = Color(0xFF4C5768);
  static const Color lightOutline = Color(0xFF8A93A3);
  static const Color lightOutlineVariant = Color(0xFFC7CFDB);
  static const Color lightPrimary = Color(0xFF0086C2);
  static const Color lightSecondary = Color(0xFF7A3CE0);
  static const Color lightTertiary = Color(0xFF5C9E00);
  static const Color lightError = Color(0xFFB3261E);
}
