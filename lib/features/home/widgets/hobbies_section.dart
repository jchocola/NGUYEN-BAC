import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../model/hobby_model.dart';

/// "Beyond Code" hobbies grid.
class HobbiesSection extends StatelessWidget {
  final List<HobbyModel> hobbies;

  const HobbiesSection({super.key, required this.hobbies});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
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
            overline: AppStrings.hobbiesOverline.tr(),
            title: AppStrings.hobbiesTitle.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingSm),
          Text(AppStrings.hobbiesSubtitle.tr(), style: textTheme.bodyLarge),
          const SizedBox(height: AppDimensions.spacingXl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: hobbies.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isDesktop ? 6 : 3,
              crossAxisSpacing: AppDimensions.spacingMd,
              mainAxisSpacing: AppDimensions.spacingMd,
              childAspectRatio: isDesktop ? 0.9 : 0.95,
            ),
            itemBuilder: (context, index) {
              final hobby = hobbies[index];
              return GlassCard(
                padding: const EdgeInsets.all(AppDimensions.spacingLg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(hobby.icon, size: 34, color: _hobbyColor(index)),
                    const SizedBox(height: AppDimensions.spacingMd),
                    Text(
                      hobby.nameKey.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hobby.descriptionKey.tr(),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Color _hobbyColor(int index) {
    const colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.tertiary,
      AppColors.surfaceTint,
      AppColors.onSecondaryContainer,
      AppColors.primaryFixedDim,
    ];
    return colors[index % colors.length];
  }
}
