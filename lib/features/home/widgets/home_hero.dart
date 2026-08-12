import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/colors/app_gradients.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/gradient_text.dart';
import '../../../core/widgets/neon_dot.dart' show NeonDot;
import '../../../core/widgets/section.dart';
import '../../../core/widgets/social_button.dart';
import '../../contact/model/social_link_model.dart';

/// Hero section of the Home page (RULE.md §25, §31).
class HomeHero extends StatelessWidget {
  final List<SocialLinkModel> socialLinks;

  const HomeHero({super.key, required this.socialLinks});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final textTheme = Theme.of(context).textTheme;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const NeonDot(),
            const SizedBox(width: 10),
            Text(
              AppStrings.heroAboutOverline.tr(),
              style: textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
                letterSpacing: 2.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingLg),
        Text(
          AppStrings.heroGreeting.tr(),
          style: textTheme.headlineMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.heroFirstName.tr(),
          style: textTheme.displayMedium?.copyWith(
            fontSize: isDesktop ? 68 : 48,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        GradientText(
          AppStrings.heroLastName.tr(),
          gradient: AppGradients.textAccent,
          style: textTheme.displayMedium?.copyWith(
            fontSize: isDesktop ? 68 : 48,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        Text(
          AppStrings.heroRole.tr(),
          style: textTheme.headlineMedium?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppDimensions.spacingMd),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(AppStrings.heroTagline.tr(), style: textTheme.bodyLarge),
        ),
        const SizedBox(height: AppDimensions.spacingXl),
        Wrap(
          spacing: AppDimensions.spacingMd,
          runSpacing: AppDimensions.spacingMd,
          children: [
            GradientButton(
              label: AppStrings.heroViewWork.tr(),
              icon: Iconsax.arrow_right,
              onPressed: () => context.go('/projects'),
            ),
            OutlineButton(
              label: AppStrings.heroContact.tr(),
              icon: Iconsax.message,
              onPressed: () => context.go('/contact'),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingXl),
        Row(
          children: [
            for (final link in socialLinks) ...[
              SocialButton(link: link, icon: _socialIcon(link.id)),
              const SizedBox(width: 12),
            ],
          ],
        ),
      ],
    );

    return Section(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: isDesktop
            ? AppDimensions.spacingXxl
            : AppDimensions.spacingXl,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: content),
                const SizedBox(width: AppDimensions.spacingXl),
                const Expanded(flex: 5, child: HeroVisual()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: AppDimensions.spacingXxl),
                const Center(child: HeroVisual()),
              ],
            ),
    );
  }

  static IconData _socialIcon(String id) => switch (id) {
    'github' => Iconsax.code,
    'linkedin' => Iconsax.profile,
    'telegram' => Iconsax.send_2,
    _ => Iconsax.sms,
  };
}

/// Decorative hero visual: orb + floating tech chips (no 3D assets needed).
class HeroVisual extends StatelessWidget {
  const HeroVisual({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      height: 420,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Gradient halo
          Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.glowCyan,
            ),
          ),
          Container(
            width: 240,
            height: 240,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.glowPurple,
            ),
          ),
          // Core orb
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryContainer,
                  AppColors.secondaryContainer,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryContainer.withValues(alpha: 0.5),
                  blurRadius: 60,
                  spreadRadius: 8,
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Iconsax.profile_2user,
                size: 84,
                color: AppColors.onPrimaryContainer,
              ),
            ),
          ),
          // Floating chips
          const _FloatingChip(
            icon: Iconsax.code_1,
            color: AppColors.primary,
            top: 30,
            left: 30,
            delay: 0,
          ),
          const _FloatingChip(
            icon: Iconsax.cloud,
            color: AppColors.tertiary,
            top: 90,
            right: 20,
            delay: 600,
          ),
          const _FloatingChip(
            icon: Iconsax.direct,
            color: AppColors.secondary,
            bottom: 40,
            left: 40,
            delay: 1200,
          ),
          const _FloatingChip(
            icon: Iconsax.flash,
            color: AppColors.neonMagenta,
            bottom: 90,
            right: 50,
            delay: 1800,
          ),
        ],
      ),
    );
  }
}

class _FloatingChip extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double? top, left, right, bottom;
  final int delay;

  const _FloatingChip({
    required this.icon,
    required this.color,
    this.top,
    this.left,
    this.right,
    this.bottom,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    final chip = Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.25), blurRadius: 18),
        ],
      ),
      child: Icon(icon, color: color, size: 24),
    );

    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: chip
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(
            begin: 0,
            end: -10,
            duration: 2200.ms,
            delay: delay.ms,
            curve: Curves.easeInOut,
          ),
    );
  }
}
