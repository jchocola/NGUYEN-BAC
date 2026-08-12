import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../model/project_model.dart';
import 'project_card.dart';

/// Compact projects preview shown on the Home page.
class ProjectsPreviewSection extends StatelessWidget {
  final List<ProjectModel> projects;

  const ProjectsPreviewSection({super.key, required this.projects});

  @override
  Widget build(BuildContext context) {
    final visible = projects.take(3).toList();
    final isDesktop = Responsive.isDesktop(context);
    final columns = isDesktop ? 3 : 1;

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: SectionTitle(
                  overline: AppStrings.projectsOverline.tr(),
                  title: AppStrings.projectsTitle.tr(),
                ),
              ),
              OutlineButton(
                label: AppStrings.projectsViewAll.tr(),
                icon: Iconsax.arrow_right,
                onPressed: () => context.go('/projects'),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visible.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: AppDimensions.spacingLg,
              mainAxisSpacing: AppDimensions.spacingLg,
              mainAxisExtent: 440,
            ),
            itemBuilder: (context, index) =>
                ProjectCard(project: visible[index]),
          ),
        ],
      ),
    );
  }
}
