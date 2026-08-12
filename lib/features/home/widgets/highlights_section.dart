import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/stat_card.dart';

/// Home hero "highlights" stat band.
class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final stats = [
      (3, '+', AppStrings.statsExperience, Iconsax.briefcase),
      (15, '+', AppStrings.statsProjects, Iconsax.folder),
      (10, '+', AppStrings.statsClients, Iconsax.profile_2user),
      (99, '%', AppStrings.statsCommitment, Iconsax.award),
    ];

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: stats.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isDesktop ? 4 : 2,
          crossAxisSpacing: AppDimensions.spacingMd,
          mainAxisSpacing: AppDimensions.spacingMd,
          childAspectRatio: isDesktop ? 1.7 : 1.4,
        ),
        itemBuilder: (context, index) {
          final (value, suffix, label, icon) = stats[index];
          return StatCard(
            value: '$value$suffix',
            label: label.tr(),
            counterTarget: value,
            icon: icon,
          );
        },
      ),
    );
  }
}
