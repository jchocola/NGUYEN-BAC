import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/colors/app_colors.dart';

/// Central text styles based on DESIGN.md typography tokens.
/// Pairing: Outfit (expressive headings) + Inter (functional body).
class AppTextStyles {
  AppTextStyles._();

  static TextTheme get textTheme {
    final base = ThemeData(brightness: Brightness.dark).textTheme;
    return base.copyWith(
      // display-lg: 72 / 80, Outfit 700, -0.02em
      displayLarge: GoogleFonts.outfit(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        height: 80 / 72,
        letterSpacing: -1.44,
        color: AppColors.onSurface,
      ),
      // display-md: 48 / 56, Outfit 700, -0.02em
      displayMedium: GoogleFonts.outfit(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        height: 56 / 48,
        letterSpacing: -0.96,
        color: AppColors.onSurface,
      ),
      // headline-lg: 32 / 40, Outfit 600
      headlineLarge: GoogleFonts.outfit(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        height: 40 / 32,
        color: AppColors.onSurface,
      ),
      // headline-lg-mobile: 24 / 32, Outfit 600
      headlineMedium: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 32 / 24,
        color: AppColors.onSurface,
      ),
      titleLarge: GoogleFonts.outfit(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 28 / 20,
        color: AppColors.onSurface,
      ),
      titleMedium: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 24 / 16,
        color: AppColors.onSurface,
      ),
      titleSmall: GoogleFonts.outfit(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        color: AppColors.onSurface,
      ),
      // body-lg: 18 / 28, Inter 400
      bodyLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28 / 18,
        color: AppColors.onSurfaceVariant,
      ),
      // body-md: 16 / 24, Inter 400
      bodyMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: AppColors.onSurfaceVariant,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: AppColors.onSurfaceVariant,
      ),
      // label-sm: 12 / 16, Inter 600, +0.05em
      labelSmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        height: 16 / 12,
        letterSpacing: 0.6,
        color: AppColors.primary,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        color: AppColors.onSurface,
      ),
    );
  }
}
