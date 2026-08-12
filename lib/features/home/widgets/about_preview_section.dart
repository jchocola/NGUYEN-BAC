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
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';

/// "My Story" section — about preview card with signature.
class AboutPreviewSection extends StatelessWidget {
  const AboutPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.storyOverline.tr(),
            title: AppStrings.storyTitle.tr(),
            gradientTitle: false,
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          GlassCard(
            padding: const EdgeInsets.all(AppDimensions.spacingXl),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: _StoryText()),
                      const SizedBox(width: AppDimensions.spacingXxl),
                      Expanded(flex: 4, child: _EarthVisual()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _StoryText(),
                      const SizedBox(height: AppDimensions.spacingXl),
                      Center(child: _EarthVisual()),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _StoryText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.storyP1.tr(), style: textTheme.bodyLarge),
        const SizedBox(height: AppDimensions.spacingMd),
        Text(AppStrings.storyP2.tr(), style: textTheme.bodyLarge),
        const SizedBox(height: AppDimensions.spacingLg),
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppGradients.brand,
              ),
              child: const Icon(
                Iconsax.profile,
                size: 22,
                color: AppColors.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.storySignature.tr(),
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  'Flutter Developer',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            OutlineButton(
              label: AppStrings.moreAboutMe.tr(),
              icon: Iconsax.arrow_right,
              onPressed: () => context.go('/about'),
            ),
          ],
        ),
      ],
    );
  }
}

class _EarthVisual extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.glowCyan,
            ),
          ),
          Container(
            width: 150,
            height: 150,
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
                  color: AppColors.primaryContainer.withValues(alpha: 0.4),
                  blurRadius: 40,
                ),
              ],
            ),
            child: const Icon(
              Iconsax.global,
              size: 72,
              color: AppColors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
