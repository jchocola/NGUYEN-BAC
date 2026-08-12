import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/responsive/responsive.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/page_shell.dart';
import '../../../core/widgets/section.dart';
import '../../../core/widgets/section_title.dart';
import '../controller/skills_controller.dart';
import '../controller/skills_extras_controller.dart';
import '../model/approach_step_model.dart';
import '../model/learning_item_model.dart';
import '../model/skill_model.dart';
import '../model/tool_model.dart';
import '../repository/skills_extras_repository.dart';
import '../repository/skills_repository.dart';
import '../widgets/approach_section.dart';
import '../widgets/learning_section.dart';
import '../widgets/skill_card_list.dart';
import '../widgets/tools_section.dart';

/// Skills page (screenshot: SKILLS).
class SkillsPage extends StatefulWidget {
  const SkillsPage({super.key});

  @override
  State<SkillsPage> createState() => _SkillsPageState();
}

class _SkillsPageState extends State<SkillsPage> {
  late final SkillsController _skillsController;
  late final SkillsExtrasController _extrasController;

  @override
  void initState() {
    super.initState();
    _skillsController = SkillsController(SkillsRepositoryImpl());
    _extrasController = SkillsExtrasController(SkillsExtrasRepository());
    _skillsController.load();
    _extrasController.load();
  }

  @override
  void dispose() {
    _skillsController.dispose();
    _extrasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      child: ListenableBuilder(
        listenable: Listenable.merge([_skillsController, _extrasController]),
        builder: (context, _) {
          return Column(
            children: [
              const _SkillsHero(),
              _CoreSkillsSection(skills: _skillsController.skills),
              _ToolsSection(tools: _extrasController.tools),
              _ApproachSection(steps: _extrasController.approachSteps),
              _LearningSection(items: _extrasController.learningItems),
            ],
          );
        },
      ),
    );
  }
}

class _SkillsHero extends StatelessWidget {
  const _SkillsHero();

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
            overline: AppStrings.skillsOverline.tr(),
            title: AppStrings.skillsTitle.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingMd),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              AppStrings.skillsSubtitle.tr(),
              style: textTheme.bodyLarge,
            ),
          ),
          const SizedBox(height: AppDimensions.spacingLg),
          GradientButton(
            label: AppStrings.skillsLetBuild.tr(),
            icon: Iconsax.arrow_right,
            onPressed: () => context.go('/contact'),
          ),
        ],
      ),
    );
  }
}

class _CoreSkillsSection extends StatelessWidget {
  final List<SkillModel> skills;

  const _CoreSkillsSection({required this.skills});

  @override
  Widget build(BuildContext context) {
    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.skillsCore.tr(),
            title: AppStrings.skillsTitle.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          SkillCardList(skills: skills),
        ],
      ),
    );
  }
}

class _ToolsSection extends StatelessWidget {
  final List<ToolModel> tools;

  const _ToolsSection({required this.tools});

  @override
  Widget build(BuildContext context) {
    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.skillsTools.tr(),
            title: AppStrings.skillsTools.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          ToolsSection(tools: tools),
        ],
      ),
    );
  }
}

class _ApproachSection extends StatelessWidget {
  final List<ApproachStepModel> steps;

  const _ApproachSection({required this.steps});

  @override
  Widget build(BuildContext context) {
    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.skillsApproach.tr(),
            title: AppStrings.skillsApproach.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          ApproachSection(steps: steps),
        ],
      ),
    );
  }
}

class _LearningSection extends StatelessWidget {
  final List<LearningItemModel> items;

  const _LearningSection({required this.items});

  @override
  Widget build(BuildContext context) {
    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(
            overline: AppStrings.skillsLearning.tr(),
            title: AppStrings.skillsLearning.tr(),
          ),
          const SizedBox(height: AppDimensions.spacingXl),
          LearningSection(items: items),
        ],
      ),
    );
  }
}
