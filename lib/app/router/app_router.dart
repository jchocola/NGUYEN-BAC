import 'package:go_router/go_router.dart';

import '../../features/about/view/about_page.dart';
import '../../features/contact/view/contact_page.dart';
import '../../features/home/view/home_page.dart';
import '../../features/projects/view/projects_page.dart';
import '../../features/skills/view/skills_page.dart';

/// Centralized route table (RULE.md §15, §16).
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const HomePage()),
      GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
      GoRoute(
        path: '/projects',
        builder: (context, state) => const ProjectsPage(),
      ),
      GoRoute(path: '/skills', builder: (context, state) => const SkillsPage()),
      GoRoute(
        path: '/contact',
        builder: (context, state) => const ContactPage(),
      ),
    ],
  );
}
