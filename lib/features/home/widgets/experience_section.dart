import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../model/experience_model.dart';

/// Experience Journey timeline.
class ExperienceSection extends StatelessWidget {
  final List<ExperienceModel> experiences;

  const ExperienceSection({super.key, required this.experiences});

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
            overline: AppStrings.experienceOverline.tr(),
            title: AppStrings.experienceTitle.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < experiences.length; i++) ...[
                      Expanded(
                        child: _ExperienceCard(
                          experience: experiences[i],
                          isFirst: i == 0,
                          isLast: i == experiences.length - 1,
                        ),
                      ),
                      if (i < experiences.length - 1)
                        const SizedBox(width: AppDimensions.spacingLg),
                    ],
                  ],
                )
              : Column(
                  children: [
                    for (var i = 0; i < experiences.length; i++) ...[
                      _ExperienceCard(
                        experience: experiences[i],
                        isFirst: i == 0,
                        isLast: i == experiences.length - 1,
                      ),
                      if (i < experiences.length - 1)
                        const SizedBox(height: AppDimensions.spacingLg),
                    ],
                  ],
                ),
        ],
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final ExperienceModel experience;
  final bool isFirst;
  final bool isLast;

  const _ExperienceCard({
    required this.experience,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      padding: const EdgeInsets.all(AppDimensions.spacingLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isFirst ? AppColors.tertiary : AppColors.primary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                experience.periodKey.tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(
            experience.titleKey.tr(),
            style: textTheme.titleLarge?.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 4),
          Text(
            experience.placeKey.tr(),
            style: textTheme.bodySmall?.copyWith(color: AppColors.secondary),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(experience.descriptionKey.tr(), style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}
