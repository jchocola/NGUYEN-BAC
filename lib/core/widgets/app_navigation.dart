import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:iconsax/iconsax.dart';

import '../colors/app_colors.dart';
import '../colors/app_gradients.dart';
import '../constants/app_constants.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_strings.dart';
import '../responsive/responsive.dart';
import '../utils/app_launcher.dart';
import 'language_switcher.dart';
import 'section.dart';
import 'theme_switcher.dart';

/// Top navigation bar (desktop + mobile).
class AppNavigation extends StatelessWidget {
  const AppNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final path = GoRouterState.of(context).uri.path;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: AppDimensions.navHeight,
      decoration: BoxDecoration(
        color: scheme.surface.withValues(alpha: 0.82),
        border: Border(
          bottom: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Section(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.gutter),
          child: Row(
            children: [
              _Logo(),
              if (isDesktop) ...[
                const Spacer(),
                _NavLinks(currentPath: path),
                const SizedBox(width: AppDimensions.spacingMd),
                const ThemeSwitcher(),
                const SizedBox(width: AppDimensions.spacingSm),
                const LanguageSwitcher(),
                const SizedBox(width: AppDimensions.spacingMd),
                _DownloadCvButton(),
              ] else ...[
                const Spacer(),
                const ThemeSwitcher(),
                const SizedBox(width: 6),
                const LanguageSwitcher(),
                const SizedBox(width: 4),
                IconButton(
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: Icon(Iconsax.menu, color: scheme.onSurface),
                  tooltip: 'Menu',
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.go('/'),
      borderRadius: BorderRadius.circular(12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.primaryContainer,
                  AppColors.secondaryContainer,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              AppConstants.appName,
              style: const TextStyle(
                color: AppColors.onPrimaryContainer,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            AppConstants.brandName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLinks extends StatelessWidget {
  final String currentPath;

  const _NavLinks({required this.currentPath});

  @override
  Widget build(BuildContext context) {
    final links = [
      ('/', AppStrings.navHome),
      ('/about', AppStrings.navAbout),
      ('/projects', AppStrings.navProjects),
      ('/skills', AppStrings.navSkills),
      ('/contact', AppStrings.navContact),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (path, key) in links) ...[
          _NavItem(
            label: key.tr(),
            active: currentPath == path,
            onTap: () => context.go(path),
          ),
          const SizedBox(width: 4),
        ],
      ],
    );
  }
}

class _NavItem extends StatefulWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.active || _hovered;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: active
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _DownloadCvButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => AppLauncher.openUrl(AppConstants.cvUrl),
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          gradient: AppGradients.primary,
          borderRadius: BorderRadius.circular(999),
        ),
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
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
