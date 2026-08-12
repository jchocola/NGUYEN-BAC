import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/skill_progress_bar.dart';
import '../../skills/model/skill_model.dart';

/// Home page skills preview (top 5 skills + "View All").
class SkillsPreviewSection extends StatelessWidget {
  final List<SkillModel> skills;

  const SkillsPreviewSection({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final visible = skills.take(5).toList();
    final isDesktop = Responsive.isDesktop(context);

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXxl,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionTitle(
                        overline: AppStrings.skillsOverline.tr(),
                        title: AppStrings.skillsTitle.tr(),
                      ),
                      const SizedBox(height: AppDimensions.spacingMd),
                      Text(
                        AppStrings.skillsSubtitle.tr(),
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: AppDimensions.spacingLg),
                      GradientButton(
                        label: AppStrings.skillsViewAll.tr(),
                        icon: Iconsax.arrow_right,
                        onPressed: () => context.go('/skills'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppDimensions.spacingXxl),
                Expanded(
                  flex: 6,
                  child: GlassCard(
                    padding: const EdgeInsets.all(AppDimensions.spacingXl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final skill in visible) ...[
                          SkillRow(
                            name: skill.nameKey.tr(),
                            value: skill.level,
                          ),
                          if (skill != visible.last)
                            const Divider(color: AppColors.border),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(
                  overline: AppStrings.skillsOverline.tr(),
                  title: AppStrings.skillsTitle.tr(),
                ),
                const SizedBox(height: AppDimensions.spacingMd),
                Text(
                  AppStrings.skillsSubtitle.tr(),
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                GlassCard(
                  padding: const EdgeInsets.all(AppDimensions.spacingXl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final skill in visible) ...[
                        SkillRow(name: skill.nameKey.tr(), value: skill.level),
                        if (skill != visible.last)
                          const Divider(color: AppColors.border),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppDimensions.spacingLg),
                GradientButton(
                  label: AppStrings.skillsViewAll.tr(),
                  icon: Iconsax.arrow_right,
                  onPressed: () => context.go('/skills'),
                ),
              ],
            ),
    );
  }
}
