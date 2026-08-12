import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/utils/app_launcher.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/page_shell.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../../../core/widgets/stat_card.dart';
import '../controller/projects_controller.dart';
import '../repository/projects_repository.dart';
import '../widgets/project_grid.dart';

/// Projects page (screenshot: PROJECTS).
class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  late final ProjectsController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ProjectsController(ProjectsRepositoryImpl());
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          return Column(
            children: [
              _ProjectsHero(
                loading: _controller.loading,
                error: _controller.error,
              ),
              Section(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.gutter,
                  vertical: AppDimensions.spacingXl,
                ),
                child: ProjectGrid(controller: _controller),
              ),
              const _StatsSection(),
            ],
          );
        },
      ),
    );
  }
}

class _ProjectsHero extends StatelessWidget {
  final bool loading;
  final String? error;

  const _ProjectsHero({required this.loading, this.error});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isDesktop = Responsive.isDesktop(context);

    return Section(
      padding: EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: isDesktop
            ? AppDimensions.spacingXxl
            : AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.projectsOverline.tr(),
            title: AppStrings.projectsTitle.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              AppStrings.projectsSubtitle.tr(),
              style: textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          Wrap(
            spacing: AppDimensions.spacingMd,
            runSpacing: AppDimensions.spacingMd,
            children: [
              GradientButton(
                label: AppStrings.ctaButton.tr(),
                icon: Iconsax.arrow_right,
                onPressed: () => context.go('/contact'),
              ),
              OutlineButton(
                label: AppStrings.projectsViewGitHub.tr(),
                icon: Iconsax.code,
                onPressed: () => AppLauncher.openUrl(AppConstants.github),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  const _StatsSection();

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final stats = [
      (15, '+', AppStrings.statsProjects, Iconsax.folder),
      (3, '+', AppStrings.statsExperience, Iconsax.briefcase),
      (10, '+', AppStrings.statsClients, Iconsax.profile_2user),
      (99, '%', AppStrings.statsCommitment, Iconsax.award),
    ];

    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.projectsSomeNumbers.tr().toUpperCase(),
            title: '15+',
            gradientTitle: true,
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          GridView.builder(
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
        ],
      ),
    );
  }
}
