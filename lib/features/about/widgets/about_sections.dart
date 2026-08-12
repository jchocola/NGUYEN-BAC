import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/colors/app_gradients.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/gradient_text.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/skill_progress_bar.dart';
import '../../../core/widgets/social_button.dart';
import '../../contact/model/social_link_model.dart';
import '../../skills/model/skill_model.dart';

/// About page hero (screenshot: ABOUT).
class AboutHero extends StatelessWidget {
  final List<SocialLinkModel> socialLinks;

  const AboutHero({super.key, required this.socialLinks});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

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
              AppStrings.heroGreeting.tr(),
              style: textTheme.headlineMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacingLg),
        Text(
          AppStrings.heroFirstName.tr(),
          style: textTheme.displayMedium?.copyWith(
            fontSize: isDesktop ? 64 : 44,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        GradientText(
          AppStrings.heroLastName.tr(),
          gradient: AppGradients.textBrand,
          style: textTheme.displayMedium?.copyWith(
            fontSize: isDesktop ? 64 : 44,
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
          constraints: const BoxConstraints(maxWidth: 500),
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
                const Expanded(flex: 5, child: _AboutVisual()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                content,
                const SizedBox(height: AppDimensions.spacingXxl),
                const Center(child: _AboutVisual()),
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

class _AboutVisual extends StatelessWidget {
  const _AboutVisual();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 340,
      height: 400,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 280,
            height: 280,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.glowPurple,
            ),
          ),
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.secondaryContainer,
                  AppColors.primaryContainer,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondaryContainer.withValues(alpha: 0.5),
                  blurRadius: 60,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: const Icon(
              Iconsax.global,
              size: 92,
              color: AppColors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

/// About Me card with stats (RULE.md §26).
class AboutCard extends StatelessWidget {
  const AboutCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    const stats = [
      ('3+', AppStrings.statsExperience, Iconsax.briefcase),
      ('15+', AppStrings.statsProjects, Iconsax.folder),
      ('✓', AppStrings.aboutLearn, Iconsax.check),
    ];

    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.spacingXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.aboutTitle.tr(),
            style: textTheme.headlineLarge?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(AppStrings.aboutP1.tr(), style: textTheme.bodyLarge),
          const SizedBox(height: AppDimensions.spacingSm),
          Text(AppStrings.aboutP2.tr(), style: textTheme.bodyLarge),
          const SizedBox(height: AppDimensions.spacingXl),
          Wrap(
            spacing: AppDimensions.spacingMd,
            runSpacing: AppDimensions.spacingMd,
            children: [
              for (final (value, key, icon) in stats)
                _MiniStat(value: value, label: key.tr(), icon: icon),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          OutlineButton(
            label: AppStrings.moreAboutMe.tr(),
            icon: Iconsax.arrow_right,
            onPressed: () => context.go('/about'),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _MiniStat({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            value,
            style: textTheme.titleMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 6),
          Text(label, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// About page skills card (compact).
class AboutSkillsCard extends StatelessWidget {
  final List<SkillModel> skills;

  const AboutSkillsCard({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    final visible = skills.take(5).toList();
    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.spacingXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SectionTitle(
                  overline: AppStrings.skillsOverline.tr(),
                  title: AppStrings.skillsTitle.tr(),
                  gradientTitle: false,
                ),
              ),
              TextButton(
                onPressed: () => context.go('/skills'),
                child: Row(
                  children: [
                    Text(AppStrings.skillsViewAll.tr()),
                    const SizedBox(width: 4),
                    const Icon(Iconsax.arrow_right, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          for (final skill in visible) ...[
            SkillRow(name: skill.nameKey.tr(), value: skill.level),
            if (skill != visible.last) const Divider(color: AppColors.border),
          ],
        ],
      ),
    );
  }
}
