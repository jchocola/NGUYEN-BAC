import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Central gradient definitions for the "Neon Nebula" design system.
class AppGradients {
  AppGradients._();

  /// Primary action gradient: Cyan → Lime (the "charging" effect).
  static const LinearGradient primary = LinearGradient(
    colors: [AppColors.primaryContainer, AppColors.tertiaryContainer],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Brand gradient: Cyan → Purple.
  static const LinearGradient brand = LinearGradient(
    colors: [AppColors.primaryContainer, AppColors.secondaryContainer],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Text gradient: Cyan → Purple (used for expressive headlines).
  static const LinearGradient textBrand = LinearGradient(
    colors: [AppColors.primary, AppColors.secondary],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Text gradient: Cyan → Lime.
  static const LinearGradient textAccent = LinearGradient(
    colors: [AppColors.primaryContainer, AppColors.tertiary],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Card border gradient (primary → tertiary).
  static const LinearGradient border = LinearGradient(
    colors: [AppColors.primaryContainer, AppColors.tertiary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Soft radial glow behind hero visuals.
  static const RadialGradient glowCyan = RadialGradient(
    colors: [Color(0x3300C2FF), Color(0x0000C2FF)],
    stops: [0.0, 1.0],
  );

  /// Soft radial glow (purple).
  static const RadialGradient glowPurple = RadialGradient(
    colors: [Color(0x33610FBF), Color(0x00610FBF)],
    stops: [0.0, 1.0],
  );

  /// Soft radial glow (lime).
  static const RadialGradient glowLime = RadialGradient(
    colors: [Color(0x339DE429), Color(0x009DE429)],
    stops: [0.0, 1.0],
  );
}
