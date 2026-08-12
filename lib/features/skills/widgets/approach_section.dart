import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/glass_card.dart';
import '../model/approach_step_model.dart';

/// "My Approach" 4-step cards.
class ApproachSection extends StatelessWidget {
  final List<ApproachStepModel> steps;

  const ApproachSection({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: steps.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: isDesktop ? 4 : 1,
        crossAxisSpacing: AppDimensions.spacingLg,
        mainAxisSpacing: AppDimensions.spacingLg,
        childAspectRatio: isDesktop ? 0.95 : 1.6,
      ),
      itemBuilder: (context, index) {
        final step = steps[index];
        final colors = _ApproachColors.at(index);
        return GlassCard(
          padding: const EdgeInsets.all(AppDimensions.spacingLg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  gradient: colors.gradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  step.icon,
                  size: 22,
                  color: AppColors.onPrimaryContainer,
                ),
              ),
              const Spacer(),
              Text(
                '0${index + 1}',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.color,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                step.titleKey.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(step.descriptionKey.tr(), style: textTheme.bodySmall),
            ],
          ),
        );
      },
    );
  }
}

class _ApproachColors {
  final LinearGradient gradient;
  final Color color;

  const _ApproachColors(this.gradient, this.color);

  static _ApproachColors at(int index) {
    const list = [
      _ApproachColors(
        LinearGradient(
          colors: [AppColors.primaryContainer, AppColors.primaryFixedDim],
        ),
        AppColors.primary,
      ),
      _ApproachColors(
        LinearGradient(
          colors: [AppColors.secondaryContainer, AppColors.secondaryFixedDim],
        ),
        AppColors.secondary,
      ),
      _ApproachColors(
        LinearGradient(
          colors: [AppColors.tertiaryContainer, AppColors.tertiary],
        ),
        AppColors.tertiary,
      ),
      _ApproachColors(
        LinearGradient(
          colors: [AppColors.surfaceTint, AppColors.secondaryContainer],
        ),
        AppColors.surfaceTint,
      ),
    ];
    return list[index % list.length];
  }
}
