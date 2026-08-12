import 'package:flutter/material.dart';

import '../../../core/widgets/page_shell.dart';
import '../../contact/controller/contact_controller.dart';
import '../../contact/repository/social_links_repository.dart';
import '../../projects/controller/projects_controller.dart';
import '../../projects/repository/projects_repository.dart';
import '../../projects/widgets/projects_preview_section.dart';
import '../../skills/controller/skills_controller.dart';
import '../../skills/repository/skills_repository.dart';
import '../controller/home_controller.dart';
import '../repository/home_repository.dart';
import '../widgets/about_preview_section.dart';
import '../widgets/experience_section.dart';
import '../widgets/highlights_section.dart';
import '../widgets/hobbies_section.dart';
import '../widgets/home_hero.dart';
import '../widgets/skills_preview_section.dart';

/// Home page (RULE.md §25). Composition root for the Home feature.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeController _homeController;
  late final SkillsController _skillsController;
  late final ProjectsController _projectsController;
  late final ContactController _contactController;

  @override
  void initState() {
    super.initState();
    _homeController = HomeController(HomeRepository());
    _skillsController = SkillsController(SkillsRepositoryImpl());
    _projectsController = ProjectsController(ProjectsRepositoryImpl());
    _contactController = ContactController(SocialLinksRepositoryImpl());

    _homeController.load();
    _skillsController.load();
    _projectsController.load();
    _contactController.load();
  }

  @override
  void dispose() {
    _homeController.dispose();
    _skillsController.dispose();
    _projectsController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          _homeController,
          _skillsController,
          _projectsController,
          _contactController,
        ]),
        builder: (context, _) {
          return Column(
            children: [
              HomeHero(socialLinks: _contactController.socialLinks),
              const HighlightsSection(),
              const AboutPreviewSection(),
              SkillsPreviewSection(skills: _skillsController.skills),
              ProjectsPreviewSection(projects: _projectsController.projects),
              ExperienceSection(experiences: _homeController.experiences),
              HobbiesSection(hobbies: _homeController.hobbies),
            ],
          );
        },
      ),
    );
  }
}
