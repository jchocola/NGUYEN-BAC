import 'package:flutter/material.dart';

import '../../../core/widgets/page_shell.dart';
import '../../../core/widgets/section.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../contact/controller/contact_controller.dart';
import '../../contact/repository/social_links_repository.dart';
import '../../projects/controller/projects_controller.dart';
import '../../projects/repository/projects_repository.dart';
import '../../projects/widgets/projects_preview_section.dart';
import '../../skills/controller/skills_controller.dart';
import '../../skills/repository/skills_repository.dart';
import '../widgets/about_sections.dart';

/// About page (screenshot: ABOUT).
class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  late final ContactController _contactController;
  late final SkillsController _skillsController;
  late final ProjectsController _projectsController;

  @override
  void initState() {
    super.initState();
    _contactController = ContactController(SocialLinksRepositoryImpl());
    _skillsController = SkillsController(SkillsRepositoryImpl());
    _projectsController = ProjectsController(ProjectsRepositoryImpl());
    _contactController.load();
    _skillsController.load();
    _projectsController.load();
  }

  @override
  void dispose() {
    _contactController.dispose();
    _skillsController.dispose();
    _projectsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          _contactController,
          _skillsController,
          _projectsController,
        ]),
        builder: (context, _) {
          return Column(
            children: [
              AboutHero(socialLinks: _contactController.socialLinks),
              _CardsRow(
                about: const AboutCard(),
                skills: AboutSkillsCard(skills: _skillsController.skills),
              ),
              ProjectsPreviewSection(projects: _projectsController.projects),
            ],
          );
        },
      ),
    );
  }
}

class _CardsRow extends StatelessWidget {
  final Widget about;
  final Widget skills;

  const _CardsRow({required this.about, required this.skills});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 1200;
    return Section(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutter,
        vertical: AppDimensions.spacingXl,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: about),
                const SizedBox(width: AppDimensions.spacingLg),
                Expanded(flex: 6, child: skills),
              ],
            )
          : Column(
              children: [
                about,
                const SizedBox(height: AppDimensions.spacingLg),
                skills,
              ],
            ),
    );
  }
}
