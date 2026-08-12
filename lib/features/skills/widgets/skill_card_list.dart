import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/tech_glyph_tile.dart';
import '../model/skill_model.dart';

/// Core skills list (skills page + reusable).
class SkillCardList extends StatelessWidget {
  final List<SkillModel> skills;

  const SkillCardList({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: skills.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 2 : 1,
        crossAxisSpacing: AppDimensions.spacingLg,
        mainAxisSpacing: AppDimensions.spacingLg,
        mainAxisExtent: 150,
      ),
      itemBuilder: (context, index) {
        final skill = skills[index];
        return GlassCard(
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          child: Row(
            children: [
              TechGlyphTile(iconKey: skill.iconKey, size: 52),
              const SizedBox(width: AppDimensions.spacingMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            skill.nameKey.tr(),
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.onSurface,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${skill.level.round()}%',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacingSm),
                    Text(
                      skill.descriptionKey.tr(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
