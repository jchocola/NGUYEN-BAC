import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../colors/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Theme mode option.
class _ThemeOption {
  final AdaptiveThemeMode mode;
  final IconData icon;
  final String label;

  const _ThemeOption(this.mode, this.icon, this.label);
}

/// Theme switcher (dark / light / system) for the app navigation.
/// Persists via `adaptive_theme` + shared_preferences.
class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  static const List<_ThemeOption> _options = [
    _ThemeOption(AdaptiveThemeMode.light, Iconsax.sun, 'Light'),
    _ThemeOption(AdaptiveThemeMode.dark, Iconsax.moon, 'Dark'),
    _ThemeOption(AdaptiveThemeMode.system, Iconsax.monitor, 'System'),
  ];

  @override
  Widget build(BuildContext context) {
    final current = AdaptiveTheme.of(context).mode;
    final icon = switch (current) {
      AdaptiveThemeMode.light => Iconsax.sun,
      AdaptiveThemeMode.dark => Iconsax.moon,
      AdaptiveThemeMode.system => Iconsax.monitor,
    };

    return PopupMenuButton<AdaptiveThemeMode>(
      tooltip: 'Theme',
      initialValue: current,
      offset: const Offset(0, 46),
      color: AppColors.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        side: const BorderSide(color: AppColors.border),
      ),
      onSelected: (mode) {
        final manager = AdaptiveTheme.of(context);
        switch (mode) {
          case AdaptiveThemeMode.light:
            manager.setLight();
          case AdaptiveThemeMode.dark:
            manager.setDark();
          case AdaptiveThemeMode.system:
            manager.setSystem();
        }
      },
      itemBuilder: (context) => [
        for (final option in _options)
          PopupMenuItem<AdaptiveThemeMode>(
            value: option.mode,
            height: 44,
            child: Row(
              children: [
                Icon(
                  option.icon,
                  size: 18,
                  color: option.mode == current
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
                ),
                const SizedBox(width: 12),
                Text(
                  option.label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: option.mode == current
                        ? AppColors.primary
                        : AppColors.onSurface,
                    fontWeight: option.mode == current
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
                const Spacer(),
                if (option.mode == current)
                  const Icon(Iconsax.check, size: 16, color: AppColors.primary),
              ],
            ),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingMd,
          vertical: AppDimensions.spacingSm,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
          border: Border.all(color: AppColors.borderHover),
        ),
        child: Icon(icon, size: 18, color: AppColors.primary),
      ),
    );
  }
}
