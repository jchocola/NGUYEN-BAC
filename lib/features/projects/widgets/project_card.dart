import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/colors/app_colors.dart';
import '../../../core/colors/app_gradients.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/app_launcher.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/hover_lift.dart';
import '../../../core/widgets/technology_badge.dart';
import '../model/project_model.dart';

/// Project card with gradient cover, tech badges and actions (RULE.md §28, §32).
class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final typeInfo = _TypeInfo.of(project.type);

    return HoverLift(
      radius: BorderRadius.circular(AppDimensions.radiusLg),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover
            Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: typeInfo.gradient,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.radiusLg),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(painter: _CoverPatternPainter()),
                  ),
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Icon(typeInfo.icon, size: 34, color: Colors.white),
                    ),
                  ),
                  Positioned(
                    top: 14,
                    left: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        project.categoryKey.tr(),
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Body
            Padding(
              padding: const EdgeInsets.all(AppDimensions.spacingLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.titleKey.tr(),
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacingSm),
                  Text(
                    project.descriptionKey.tr(),
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppDimensions.spacingMd),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final tech in project.technologyKeys)
                        TechnologyBadge(techKey: tech),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacingLg),
                  Row(
                    children: [
                      Expanded(
                        child: _ActionButton(
                          label: AppStrings.projectsLiveDemo.tr(),
                          icon: Iconsax.eye,
                          filled: true,
                          onTap: () =>
                              AppLauncher.openUrl(project.demoUrl ?? ''),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacingSm),
                      Expanded(
                        child: _ActionButton(
                          label: AppStrings.projectsViewCode.tr(),
                          icon: Iconsax.code_1,
                          filled: false,
                          onTap: () =>
                              AppLauncher.openUrl(project.githubUrl ?? ''),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  const _ActionButton({
    required this.label,
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
      color: filled ? AppColors.onPrimaryContainer : AppColors.primary,
      fontWeight: FontWeight.w700,
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: filled ? AppGradients.primary : null,
          color: filled ? null : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(999),
          border: filled ? null : Border.all(color: AppColors.borderHover),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: textStyle?.color),
            const SizedBox(width: 6),
            Text(label, style: textStyle),
          ],
        ),
      ),
    );
  }
}

/// Maps a project type to cover visuals.
class _TypeInfo {
  final LinearGradient gradient;
  final IconData icon;

  const _TypeInfo(this.gradient, this.icon);

  static _TypeInfo of(ProjectType type) => switch (type) {
    ProjectType.mobile => const _TypeInfo(
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.primaryContainer, AppColors.secondaryContainer],
      ),
      Iconsax.mobile,
    ),
    ProjectType.web => const _TypeInfo(
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.secondaryContainer, AppColors.primaryContainer],
      ),
      Iconsax.monitor,
    ),
    ProjectType.uiux => const _TypeInfo(
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.tertiaryContainer, AppColors.primaryContainer],
      ),
      Iconsax.pen_tool,
    ),
    ProjectType.tools => const _TypeInfo(
      LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.secondaryContainer, AppColors.tertiaryContainer],
      ),
      Iconsax.cpu,
    ),
  };
}

/// Subtle decorative diagonal lines on the project cover.
class _CoverPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    for (double x = -size.height; x < size.width; x += 28) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + size.height, 0),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
