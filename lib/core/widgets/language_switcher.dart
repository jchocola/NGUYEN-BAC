import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../colors/app_colors.dart';
import '../constants/app_dimensions.dart';

/// Language option model.
class _LanguageOption {
  final Locale locale;
  final String code;
  final String name;

  const _LanguageOption(this.locale, this.code, this.name);
}

/// Language switcher for the app navigation (RULE.md §20).
/// Uses easy_localization `context.setLocale` — the choice persists
/// because `saveLocale: true` is configured in `main.dart`.
class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  static const List<_LanguageOption> _options = [
    _LanguageOption(Locale('en'), 'EN', 'English'),
    _LanguageOption(Locale('vi'), 'VI', 'Tiếng Việt'),
    _LanguageOption(Locale('ru'), 'RU', 'Русский'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentCode = context.locale.languageCode.toUpperCase();
    final current = _options.firstWhere(
      (option) => option.code == currentCode,
      orElse: () => _options.first,
    );

    return PopupMenuButton<_LanguageOption>(
      tooltip: 'Language',
      initialValue: current,
      offset: const Offset(0, 46),
      color: AppColors.surfaceContainerLow,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        side: const BorderSide(color: AppColors.border),
      ),
      onSelected: (option) => context.setLocale(option.locale),
      itemBuilder: (context) => [
        for (final option in _options)
          PopupMenuItem<_LanguageOption>(
            value: option,
            height: 44,
            child: Row(
              children: [
                Text(
                  option.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: option.code == currentCode
                        ? AppColors.primary
                        : AppColors.onSurface,
                    fontWeight: option.code == currentCode
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
                const Spacer(),
                if (option.code == currentCode)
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
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Iconsax.global, size: 16, color: AppColors.primary),
            const SizedBox(width: 6),
            Text(
              currentCode,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Iconsax.arrow_down,
              size: 14,
              color: AppColors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
