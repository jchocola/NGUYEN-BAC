import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../controller/projects_controller.dart';
import '../model/project_model.dart';
import 'project_card.dart';

/// Projects grid with filter chips (RULE.md §28).
class ProjectGrid extends StatelessWidget {
  final ProjectsController controller;

  const ProjectGrid({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final projects = controller.filteredProjects;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FilterBar(controller: controller),
        const SizedBox(height: AppDimensions.spacingXl),
        if (projects.isEmpty)
          _EmptyState()
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: projects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isDesktop ? 3 : (isDesktop ? 3 : 1),
              crossAxisSpacing: AppDimensions.spacingLg,
              mainAxisSpacing: AppDimensions.spacingLg,
              mainAxisExtent: 440,
            ),
            itemBuilder: (context, index) =>
                ProjectCard(project: projects[index]),
          ),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  final ProjectsController controller;

  const _FilterBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    final filters = <(ProjectType?, String)>[
      (null, AppStrings.projectsFilterAll),
      (ProjectType.mobile, AppStrings.projectsFilterMobile),
      (ProjectType.web, AppStrings.projectsFilterWeb),
      (ProjectType.uiux, AppStrings.projectsFilterUi),
      (ProjectType.tools, AppStrings.projectsFilterTools),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final (type, key) in filters) ...[
            _FilterChip(
              label: key.tr(),
              active: controller.selectedType == type,
              onTap: () => controller.selectType(type),
            ),
            const SizedBox(width: AppDimensions.spacingSm),
          ],
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.spacingLg,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          gradient: active
              ? const LinearGradient(
                  colors: [
                    AppColors.primaryContainer,
                    AppColors.secondaryContainer,
                  ],
                )
              : null,
          color: active ? null : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: active ? Colors.transparent : AppColors.borderHover,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: active
                ? AppColors.onPrimaryContainer
                : AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.spacingXxl),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(Iconsax.folder, size: 40, color: AppColors.outline),
          const SizedBox(height: AppDimensions.spacingMd),
          Text(
            AppStrings.projectsNoResults.tr(),
            style: textTheme.titleMedium?.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.projectsNoResultsDesc.tr(),
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
