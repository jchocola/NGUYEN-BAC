import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../colors/app_colors.dart';
import '../colors/app_gradients.dart';
import '../constants/app_constants.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../utils/app_launcher.dart';
import 'language_switcher.dart';
import 'theme_switcher.dart';

/// Animated drawer used on mobile/tablet (RULE.md §16).
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final links = [
      ('/', AppStrings.navHome, Iconsax.home),
      ('/about', AppStrings.navAbout, Iconsax.user),
      ('/projects', AppStrings.navProjects, Iconsax.folder),
      ('/skills', AppStrings.navSkills, Iconsax.code),
      ('/contact', AppStrings.navContact, Iconsax.message),
    ];

    return Drawer(
      backgroundColor: AppColors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primaryContainer,
                          AppColors.secondaryContainer,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'NB',
                      style: TextStyle(
                        color: AppColors.onPrimaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Iconsax.close_circle,
                      color: AppColors.onSurface,
                    ),
                    tooltip: 'Close',
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingXl),
              for (final (route, key, icon) in links) ...[
                _DrawerItem(
                  icon: icon,
                  label: key.tr(),
                  active: path == route,
                  onTap: () {
                    Navigator.of(context).pop();
                    context.go(route);
                  },
                ),
                const SizedBox(height: 8),
              ],
              const Spacer(),
              Row(
                children: [
                  const ThemeSwitcher(),
                  const SizedBox(width: AppDimensions.spacingSm),
                  const LanguageSwitcher(),
                ],
              ),
              const SizedBox(height: AppDimensions.spacingLg),
              InkWell(
                onTap: () => AppLauncher.openUrl(AppConstants.cvUrl),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    gradient: AppGradients.primary,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Iconsax.import,
                          size: 16,
                          color: AppColors.onPrimaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppStrings.navDownloadCv.tr(),
                          style: const TextStyle(
                            color: AppColors.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: active
              ? AppColors.primary.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: active
                ? AppColors.primary.withValues(alpha: 0.5)
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: active ? AppColors.primary : AppColors.onSurfaceVariant,
            ),
            const SizedBox(width: 14),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: active ? AppColors.primary : AppColors.onSurface,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
