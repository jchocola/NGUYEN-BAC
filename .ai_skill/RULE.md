# Flutter Portfolio Website — AI Agent Skill

## 1. Purpose

This skill defines the engineering rules for an AI coding agent working on a modern Flutter Web personal portfolio.

The agent MUST follow this document when creating, modifying, refactoring, or extending the project.

The project is a responsive personal portfolio website for a Flutter Developer and contains:

- Home
- About
- Projects
- Skills
- Contact
- Navigation
- Theme switching
- Localization
- Responsive/adaptive layouts
- Reusable UI components
- Animations
- Project cards
- Skills visualization
- Contact forms
- External links

The primary objective is to produce code that is:

- clean
- scalable
- maintainable
- responsive
- reusable
- strongly typed
- easy for another developer or AI agent to understand
- visually consistent
- production-ready

---

# 2. Technology Stack

The project MUST use Flutter.

Required dependencies:

```yaml
dependencies:
  adaptive_theme: ^3.7.2
  easy_localization: ^3.0.8
  flutter:
    sdk: flutter
  go_router: ^17.5.0
  iconsax: ^0.0.8
  logger: ^2.7.0
  sizer: ^3.1.3


  3. Architecture
3.1 Architecture Pattern
The project MUST follow:
MVC + Feature-Based Architecture + Repository Pattern
MVC is used to separate:
Model
View
Controller
However, because Flutter applications can become difficult to maintain with a pure MVC structure, the project should combine MVC with feature-based organization.
Recommended architecture:
UI / View
   ↓
Controller
   ↓
Repository
   ↓
Data Source
   ↓
External / Local Data
Models are shared between the layers.


4. MVC Pattern
4.1 Model
The Model represents application data and domain objects.
Examples:
ProjectModel
SkillModel
ExperienceModel
SocialLinkModel
ContactModel
Models MUST NOT contain UI logic.

Example:
class ProjectModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final String image;
  final List<String> technologies;
  final String? githubUrl;
  final String? demoUrl;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.image,
    required this.technologies,
    this.githubUrl,
    this.demoUrl,
  });
}


Models should preferably be immutable.
Use:
final
const


5. View
The View is responsible ONLY for displaying UI.
Examples:
HomePage
AboutPage
ProjectsPage
SkillsPage
ContactPage
Views should not contain:
API requests
business logic
routing logic
large data transformations
database logic
complex state management
Bad:
onPressed: () async {
  final response = await http.get(...);
  ...
}

Good:
onPressed: controller.openProject,
The View should communicate with the Controller.


6. Controller
Controllers contain page-level behavior and UI state.
Example:
class ProjectsController extends ChangeNotifier {
  List<ProjectModel> projects = [];

  String selectedCategory = 'All';

  void selectCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }
}

Controllers are responsible for:
filtering
sorting
selection
UI state
loading state
form state
navigation triggers
interaction logic
Controllers MUST NOT contain widget-building logic.

avoid:
Widget buildSomething() {
  return Container(...);
}
Instead, keep UI inside Views or reusable Widgets.


7. Repository Pattern
Data access should be abstracted through repositories.
Example:
abstract class ProjectsRepository {
  Future<List<ProjectModel>> getProjects();
}

Implementation:
class ProjectsRepositoryImpl implements ProjectsRepository {
  @override
  Future<List<ProjectModel>> getProjects() async {
    return [];
  }
}
This allows the application to change its data source without modifying the UI.
Possible future sources:
Local JSON
Firebase
REST API
GraphQL
Firestore
Static data
CMS

The View must never directly access these sources.

8. Feature-Based Folder Structure
Recommended structure:

lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   ├── router/
│   │   └── app_router.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   ├── light_theme.dart
│   │   └── dark_theme.dart
│   └── localization/
│
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   ├── app_strings.dart
│   │   └── app_assets.dart
│   │
│   ├── colors/
│   │   └── app_colors.dart
│   │
│   ├── icons/
│   │   └── app_icons.dart
│   │
│   ├── responsive/
│   │   ├── responsive.dart
│   │   ├── responsive_breakpoints.dart
│   │   └── adaptive_layout.dart
│   │
│   ├── utils/
│   │   ├── logger.dart
│   │   ├── validators.dart
│   │   └── url_launcher.dart
│   │
│   └── widgets/
│       ├── app_button.dart
│       ├── app_card.dart
│       ├── section_title.dart
│       ├── social_button.dart
│       └── gradient_text.dart
│
├── features/
│   │
│   ├── home/
│   │   ├── model/
│   │   ├── controller/
│   │   ├── repository/
│   │   ├── view/
│   │   └── widgets/
│   │
│   ├── about/
│   │   ├── model/
│   │   ├── controller/
│   │   ├── repository/
│   │   ├── view/
│   │   └── widgets/
│   │
│   ├── projects/
│   │   ├── model/
│   │   ├── controller/
│   │   ├── repository/
│   │   ├── view/
│   │   └── widgets/
│   │
│   ├── skills/
│   │   ├── model/
│   │   ├── controller/
│   │   ├── repository/
│   │   ├── view/
│   │   └── widgets/
│   │
│   └── contact/
│       ├── model/
│       ├── controller/
│       ├── repository/
│       ├── view/
│       └── widgets/
│
└── generated/


9. Feature Isolation
Each feature should be independent.
For example:
features/projects/
contains everything specifically related to projects.
Do NOT create:
features/projects/
  random_widgets/
  helpers/
  global/
unless those files are genuinely project-specific.
Reusable components belong in:
core/widgets/


10. Adaptive Design
Adaptive Design is mandatory.
The website MUST work correctly on:
Mobile
Tablet
Laptop
Desktop
Large Desktop
Do not simply scale the desktop UI down.
The layout should adapt structurally.


11. Responsive Breakpoints
Use centralized breakpoints.
Recommended:
class ResponsiveBreakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
  static const double largeDesktop = 1600;
}
The exact values may be adjusted if the design requires it.
Never scatter values such as:
if (width < 768)
throughout the project.
Instead use:
Responsive.isMobile(context)
Responsive.isTablet(context)
Responsive.isDesktop(context)


12. Sizer Package
The project MUST use:
sizer: ^3.1.3
for responsive sizing where appropriate.
Initialize the application correctly around the root application.
Example:
Sizer(
  builder: (context, orientation, deviceType) {
    return const App();
  },
)
Use Sizer for:
typography scaling
spacing
image dimensions
component dimensions
responsive values
Example:
padding: EdgeInsets.symmetric(
  horizontal: 4.w,
  vertical: 2.h,
),
However, Sizer MUST NOT be used blindly for every dimension.
Fixed dimensions are acceptable when they improve consistency:
const SizedBox(height: 24)


4. Responsive Helper
Create a reusable helper:
class Responsive {
  static bool isMobile(BuildContext context) {
    return MediaQuery.sizeOf(context).width < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= 600 && width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 1200;
  }
}
For complex layouts use:
LayoutBuilder
Example:
LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth < 600) {
      return const MobileLayout();
    }

    if (constraints.maxWidth < 1200) {
      return const TabletLayout();
    }

    return const DesktopLayout();
  },
)

15. Go Router
Routing MUST use:
go_router: ^17.5.0
Centralize routes.
Example:
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/about',
      builder: (context, state) => const AboutPage(),
    ),
    GoRoute(
      path: '/projects',
      builder: (context, state) => const ProjectsPage(),
    ),
    GoRoute(
      path: '/skills',
      builder: (context, state) => const SkillsPage(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactPage(),
    ),
  ],
);
Navigation should NEVER be implemented using arbitrary manual route management.
Use:
context.go('/projects');
or:
context.push('/projects');
depending on navigation requirements.

16. Navigation Structure
Routes:
/
├── /about
├── /projects
├── /skills
└── /contact
Navigation component:
Home
About
Projects
Skills
Contact
Download CV
Desktop:
Logo | Home | About | Projects | Skills | Contact | Download CV
Mobile:
Logo | Menu
The mobile menu should open an animated drawer or overlay.


16. Navigation Structure
Routes:
/
├── /about
├── /projects
├── /skills
└── /contact
Navigation component:
Home
About
Projects
Skills
Contact
Download CV
Desktop:
Logo | Home | About | Projects | Skills | Contact | Download CV
Mobile:
Logo | Menu
The mobile menu should open an animated drawer or overlay.



18. Theme Rules
Do not hardcode colors inside widgets.
Bad:
Container(
  color: Color(0xFF12CFF3),
)
Good:
Container(
  color: AppColors.primary,
)
Define colors centrally:
class AppColors {
  static const background = Color(0xFF02080D);
  static const surface = Color(0xFF07131B);
  static const primary = Color(0xFF12CFF3);
  static const secondary = Color(0xFF65E86D);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFFAAB7C0);
}



19. Localization
Use:
easy_localization: ^3.0.8
All user-facing text SHOULD be localized.
Do not write:
Text('View My Work')
directly inside complex application code.
Prefer:
Text(LocaleKeys.home_viewWork.tr())

Localization structure:
assets/
└── translations/
    ├── en.json
    ├── vi.json
    └── ru.json
Example:
{
  "home": {
    "greeting": "Hi there 👋",
    "role": "Flutter Developer",
    "view_work": "View My Work",
    "contact": "Contact Me"
  }
}


20. Localization Rules
The AI agent MUST:
never concatenate translated strings unnecessarily
avoid hardcoded user-facing text
keep translation keys semantic
maintain identical keys across languages
use English as the fallback language
support Vietnamese
allow additional languages in the future
Good:
LocaleKeys.projects.title.tr()
Bad:
Text(
  language == 'vi'
      ? 'Dự án'
      : 'Projects',
)


21. Iconsax
Use:
iconsax: ^0.0.8
for standard interface icons.
Examples:
Iconsax.home
Iconsax.user
Iconsax.folder
Iconsax.code
Iconsax.message
Iconsax.arrow_right
Iconsax.download
Iconsax.send
Do not use random Unicode symbols as interface icons.
Decorative emojis are acceptable when intentionally used as part of the visual design.


22. Custom Icons
Technology logos such as:
Flutter
Firebase
Dart
Git
GitHub
Figma
should use dedicated SVG/image assets rather than Iconsax.
Recommended:
assets/icons/flutter.svg
assets/icons/firebase.svg
assets/icons/dart.svg
assets/icons/git.svg
Create an AppIcons abstraction when appropriate.


23. Logger
Use:
logger: ^2.7.0
for development/debug logging.
Create:

class AppLogger {
  static final Logger _logger = Logger();

  static void info(String message) {
    _logger.i(message);
  }

  static void error(
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    _logger.e(
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }
}

Do not use:
print()
for application debugging.
Use:
AppLogger.info('Projects loaded');
Errors:
AppLogger.error(
  'Failed to load projects',
  error,
  stackTrace,
);


24. UI Components
Create reusable components instead of duplicating UI.
Required reusable widgets:
AppButton
GradientButton
OutlineButton
GlassCard
SectionTitle
SocialButton
TechnologyBadge
SkillProgressBar
ProjectCard
AnimatedGradientText
ResponsiveContainer
AppNavigation
AppFooter

Example:
class GlassCard extends StatelessWidget {
  final Widget child;

  const GlassCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: child,
    );
  }
}

25. Home Page
The Home Page should contain:
Navigation
Hero
About Preview
Skills Preview
Projects
Contact CTA
Footer


Hero:
Hi there 👋

NGUYEN BAC

Flutter Developer

I build beautiful, high-performance
cross-platform applications with Flutter.

[View My Work] [Contact Me]

GitHub
LinkedIn
Telegram
Email
Hero visual:
3D developer character
+
gradient orb
+
Flutter icon
+
Firebase icon
+
Git icon
+
rocket



26. About Preview
The Home Page should contain a short About card.
Content:
About Me

I'm a passionate Flutter developer with 3+ years
of experience building mobile apps that are fast,
beautiful, and user-friendly.

I love turning ideas into real products.
Stats:
3+ Years Experience
15+ Projects Completed
Always Learning New Things
Button:
More About Me


27. Skills Preview
Display:
Flutter        95%
Dart           90%
Firebase       85%
UI/UX Design   80%
Git & GitHub   90%
Progress bars should animate when entering the viewport.
Animation:
0% → target percentage
Duration:
900ms
Use easing:
easeOutCubic


28. Projects
Projects should be represented by models.
Example:
const ProjectModel(
  id: 'sport-hub',
  title: 'Sport Hub',
  category: 'Fitness',
  description:
      'A fitness tracking app with workout plans, progress tracking and analytics.',
  image: AppAssets.sportHub,
  technologies: [
    'Flutter',
    'Firebase',
  ],
);
Project cards should include:
Image
Project name
Category
Description
Technology badges
Open project button


Desktop:
3 cards per row
Tablet:
2 cards per row
Mobile:
horizontal carousel


29. Contact CTA
The homepage should finish with:
Let's Work Together

Have a project in mind or want to collaborate?
Feel free to reach out!

[Get In Touch]
Information:
Email
Location
Availability
Availability should visually display:
● Open for work
with a subtle green pulse.


30. Animations
Animations should feel premium and subtle.
Required animation types:
Fade In
Fade Up
Scale
Hover Lift
Gradient Movement
Floating Icons
Progress Animation
Page Transition
Button Ripple
Avoid excessive animation.
Do NOT animate every element simultaneously

USE PLUGINS :  flutter_animate 4.5.2 , animated_text_kit

31. Hero Animation
The hero character may have subtle parallax.
Desktop:
Mouse movement
        ↓
character moves slightly
        ↓
background orb moves slightly
        ↓
floating icons move at different speeds
Movement should be extremely subtle.
Recommended maximum:
10–15 px
Never create aggressive motion.


32. Project Card Hover
Desktop hover:
translateY(-6px)
image scale 1.03
border becomes brighter
soft glow appears
Duration:
200–300ms
Mobile should not depend on hover.

33. Accessibility
All components must support:
Keyboard navigation
Focus states
Semantic buttons
Semantic links
Screen readers
Readable contrast
Reduced motion
Interactive elements must have visible focus states.
Do not use a GestureDetector as a replacement for a semantic button when a button is appropriate.


34. Performance
The AI agent MUST consider performance.
Rules:
use const wherever possible
avoid unnecessary rebuilds
split large widgets
lazy-load project images
optimize images
avoid oversized assets
avoid excessive blur
avoid unnecessary animations
use RepaintBoundary when appropriate
do not perform expensive calculations inside build()
Bad:
Widget build(BuildContext context) {
  final hugeList = calculateHugeList();

  return ...
}
Move calculations into the controller/repository.


35. Asset Management
Do not hardcode asset paths everywhere.
Create:
class AppAssets {
  static const developer = 'assets/images/developer.webp';
  static const earth = 'assets/images/earth.webp';

  static const flutter = 'assets/icons/flutter.svg';
  static const firebase = 'assets/icons/firebase.svg';

  static const sportHub = 'assets/projects/sport_hub.webp';
  static const taskFlow = 'assets/projects/task_flow.webp';
  static const foodie = 'assets/projects/foodie.webp';
}



36. Naming Convention
Use:
PascalCase
for classes:
ProjectCard
ProjectsController
ProjectsRepository
Use:
camelCase
for variables:
selectedProject
isLoading
projectList
Use:
snake_case

or file names:
project_card.dart
projects_controller.dart
projects_page.dart
37. Widget Size Rule
Do not create huge widgets.
If a widget exceeds approximately:
150–250 lines
consider splitting it.
For example:
Instead of:
HomePage
containing everything, use:


HomePage
 ├── HomeHero
 ├── AboutPreview
 ├── SkillsPreview
 ├── ProjectsSection
 ├── ContactCTA
 └── AppFooter


 38. Controller Rules
Controllers should not directly depend on Flutter UI widgets.
Good:
class SkillsController extends ChangeNotifier {
  final List<SkillModel> skills;

  SkillsController(this.skills);

  List<SkillModel> get primarySkills =>
      skills.where((skill) => skill.isPrimary).toList();
}
Bad:
class SkillsController {
  Widget buildSkillCard() {
    return Container(...);
  }
}


39. Repository Rules
Repositories abstract data.
Good:
abstract class ProjectRepository {
  Future<List<ProjectModel>> getProjects();
}
View:
controller.loadProjects();
Controller:
final projects = await repository.getProjects();
Repository:
JSON / API / Firebase / local data
The UI must not know where the data comes from.

40. Error Handling
Every asynchronous operation should have predictable states:
Initial
Loading
Success
Empty
Error
Example:
enum ViewState {
  initial,
  loading,
  success,
  empty,
  error,
}
UI should render appropriate states.
Example:
Loading:
CircularProgressIndicator

Empty:
No projects available

Error:
Something went wrong
Try Again
Do not silently swallow exceptions.


41. Forms
Contact form should contain:
Name
Email
Subject
Message
Submit
Validation:
Name required
Email valid
Subject required
Message required
The Controller should handle validation.
The View should display validation messages.

42. External Links
External links such as:
GitHub
LinkedIn
Telegram
CV
Project Demo
must be centralized.
Do not scatter URLs through widgets.
Example:
class AppLinks {
  static const github = '...';
  static const linkedin = '...';
  static const telegram = '...';
  static const cv = '...';
}


43. Code Style
Use modern Dart style.
Prefer:
const
final
late final
required
sealed
enum
extension
when appropriate.
Avoid unnecessary mutable state.
Avoid:
dynamic
unless absolutely necessary.


Avoid:
var
when the explicit type significantly improves readability.
44. Null Safety
Null safety is mandatory.
Do not use:
String?
without a real reason.
Avoid excessive:
!

Bad:
project!.title
Prefer explicit handling:
if (project == null) {
  return const SizedBox.shrink();
}

45. Theme Colors
Never create arbitrary colors inside individual widgets.
Centralize:
AppColors
AppGradients
AppTextStyles
AppDimensions
Recommended structure:
core/
├── colors/
│   ├── app_colors.dart
│   └── app_gradients.dart
│
├── theme/
│   ├── app_theme.dart
│   ├── light_theme.dart
│   └── dark_theme.dart
│
└── constants/
    └── app_dimensions.dart



46. Design Tokens
Use centralized tokens.
Example:
class AppDimensions {
  static const double radiusSmall = 8;
  static const double radiusMedium = 12;
  static const double radiusLarge = 16;
  static const double radiusXLarge = 24;

  static const double spacingXs = 4;
  static const double spacingSm = 8;
  static const double spacingMd = 16;
  static const double spacingLg = 24;
  static const double spacingXl = 32;
}
This makes the design consistent

47. AI Agent Workflow
When implementing a new feature, the AI agent MUST follow this order:
1. Understand the existing architecture
2. Inspect related feature
3. Identify reusable components
4. Create/update Model
5. Create/update Repository
6. Create/update Controller
7. Create View
8. Extract reusable Widgets
9. Add routing
10. Add localization
11. Add responsive behavior
12. Add theme support
13. Add animations
14. Run formatter
15. Run analyzer
16. Fix errors
17. Verify desktop
18. Verify tablet
19. Verify mobile
Do not immediately generate a huge single Dart file.


48. Before Creating Code
The AI agent MUST inspect:
pubspec.yaml
lib/
assets/
existing routes
existing theme
existing localization
existing reusable widgets
Before creating a new class, check whether an equivalent class already exists.
Do not duplicate:
AppButton
AppColors
Responsive
AppLogger
ProjectCard

49. Modification Rules
When modifying existing code:
Preserve existing architecture.
Do not rewrite unrelated files.
Do not introduce unnecessary dependencies.
Reuse existing components.
Preserve existing naming conventions.
Keep localization intact.
Keep responsive behavior intact.
Avoid breaking existing routes.
Explain architectural changes when significant.
50. Responsive Testing Checklist
Every page MUST be checked at:
375 × 812
390 × 844
768 × 1024
1024 × 768
1280 × 800
1440 × 900
1920 × 1080


Check:
Navigation
Hero
Typography
Cards
Images
Buttons
Spacing
Overflow
Horizontal scrolling
Footer
Forms
No:
overflow
clipped text
overlapping cards
off-screen buttons
unreadable typography


51. Mobile Design Rules
Mobile is not a reduced desktop.
On mobile:
navigation becomes hamburger
two-column sections become one column
hero becomes vertical
large 3D assets become smaller
project cards can become horizontal scrolling
buttons can become full-width
typography decreases proportionally
decorative elements should be reduced
unnecessary animations should be disabled or simplified

52. Desktop Design Rules
Desktop should use the available horizontal space efficiently.
Maximum content width:
1440px
Avoid stretching content across extremely large screens.
Use:
Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(
      maxWidth: 1440,
    ),
    child: ...
  ),
)

53. Visual Hierarchy
Every page should have:
Primary visual
↓
Primary heading
↓
Supporting description
↓
Primary action
↓
Secondary information
Do not make every element equally bright.
The most important elements should receive:
gradient
larger typography
higher contrast
glow
Secondary elements should be quieter.


54. Gradient Rules
Primary gradient:
Cyan → Green → Lime
Secondary:
Blue → Cyan
Use gradients for:
Hero name
Primary buttons
Active navigation indicator
Progress bars
Important highlights
Do not apply gradients to:
every card
every heading
body text
large backgrounds


55. Glassmorphism Rules
Glass cards should use:
dark translucent background
subtle border
small amount of blur
soft glow
Avoid excessive transparency.
Recommended:
background opacity: 0.65–0.85
border opacity: 0.15–0.30
blur: 10–20

56. Navigation Active State
Active navigation item should have:
white/bright text
small gradient underline
subtle glow
Example:
Home
────
The indicator should animate when navigation changes.


57. Page Transitions
Use subtle transitions between routes.
Recommended:
Fade
Fade + slight vertical movement
Avoid:
large zoom
3D rotation
long transitions
Transition duration:
200–400ms


58. SEO / Flutter Web
For Flutter Web, provide appropriate:
page title
meta description
favicon
semantic labels
Each page should have a meaningful title:
Nguyen Bac — Flutter Developer
Nguyen Bac — About
Nguyen Bac — Projects
Nguyen Bac — Skills
Nguyen Bac — Contact


59. Final Quality Standard
Before considering a task complete, the AI agent MUST verify:
[ ] Architecture follows MVC
[ ] Repository layer is used where appropriate
[ ] No business logic inside Views
[ ] No UI code inside Controllers
[ ] Models are immutable where possible
[ ] go_router is used
[ ] adaptive_theme is used
[ ] easy_localization is used
[ ] iconsax is used for interface icons
[ ] logger is used instead of print
[ ] sizer is used appropriately
[ ] Responsive design works
[ ] Mobile layout is structurally adaptive
[ ] Tablet layout is supported
[ ] Desktop layout is supported
[ ] Light theme works
[ ] Dark theme works
[ ] Text is localized
[ ] Assets are centralized
[ ] Colors are centralized
[ ] Components are reusable
[ ] No duplicated UI logic
[ ] No unnecessary dependencies
[ ] No hardcoded responsive magic numbers
[ ] No unnecessary ! operators
[ ] No debug print statements
[ ] No analyzer errors
[ ] Code is formatted
[ ] Animations respect reduced-motion preferences
[ ] Keyboard navigation works
[ ] No horizontal overflow

60. Golden Rule
The AI agent should always prefer:
Simple architecture
        +
Reusable components
        +
Adaptive layout
        +
Strong visual hierarchy
        +
Clean code
        +
Minimal dependencies
over:
Huge widgets
Hardcoded values
Duplicated UI
Excessive animations
Random packages
Business logic inside Views
Desktop-only layouts