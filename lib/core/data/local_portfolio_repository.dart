import 'package:iconsax/iconsax.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_strings.dart';
import '../../features/home/model/experience_model.dart';
import '../../features/home/model/hobby_model.dart';
import '../../features/projects/model/project_model.dart';
import '../../features/skills/model/approach_step_model.dart';
import '../../features/skills/model/learning_item_model.dart';
import '../../features/skills/model/skill_model.dart';
import '../../features/skills/model/tool_model.dart';

/// In-memory local data source for the portfolio.
/// Swapping to JSON / API / Firebase later only requires replacing this class.
class LocalPortfolioRepository {
  LocalPortfolioRepository._();

  static const List<SkillModel> skills = [
    SkillModel(
      id: 'flutter',
      nameKey: AppStrings.skillFlutter,
      descriptionKey: AppStrings.skillFlutterDesc,
      level: 95,
      iconKey: 'flutter',
      isPrimary: true,
    ),
    SkillModel(
      id: 'dart',
      nameKey: AppStrings.skillDart,
      descriptionKey: AppStrings.skillDartDesc,
      level: 90,
      iconKey: 'dart',
      isPrimary: true,
    ),
    SkillModel(
      id: 'firebase',
      nameKey: AppStrings.skillFirebase,
      descriptionKey: AppStrings.skillFirebaseDesc,
      level: 85,
      iconKey: 'firebase',
    ),
    SkillModel(
      id: 'ui_ux',
      nameKey: AppStrings.skillUx,
      descriptionKey: AppStrings.skillUxDesc,
      level: 80,
      iconKey: 'figma',
    ),
    SkillModel(
      id: 'git_github',
      nameKey: AppStrings.skillGit,
      descriptionKey: AppStrings.skillGitDesc,
      level: 90,
      iconKey: 'git',
    ),
    SkillModel(
      id: 'state',
      nameKey: AppStrings.skillState,
      descriptionKey: AppStrings.skillStateDesc,
      level: 90,
      iconKey: 'bloc',
    ),
  ];

  static const List<ExperienceModel> experiences = [
    ExperienceModel(
      id: 'exp1',
      periodKey: AppStrings.exp1Period,
      titleKey: AppStrings.exp1Title,
      placeKey: AppStrings.exp1Place,
      descriptionKey: AppStrings.exp1Desc,
    ),
    ExperienceModel(
      id: 'exp2',
      periodKey: AppStrings.exp2Period,
      titleKey: AppStrings.exp2Title,
      placeKey: AppStrings.exp2Place,
      descriptionKey: AppStrings.exp2Desc,
    ),
    ExperienceModel(
      id: 'exp3',
      periodKey: AppStrings.exp3Period,
      titleKey: AppStrings.exp3Title,
      placeKey: AppStrings.exp3Place,
      descriptionKey: AppStrings.exp3Desc,
    ),
  ];

  static const List<HobbyModel> hobbies = [
    HobbyModel(
      id: 'traveling',
      nameKey: AppStrings.hobbyTraveling,
      descriptionKey: AppStrings.hobbyTravelingDesc,
      icon: Iconsax.airplane,
    ),
    HobbyModel(
      id: 'photography',
      nameKey: AppStrings.hobbyPhotography,
      descriptionKey: AppStrings.hobbyPhotographyDesc,
      icon: Iconsax.camera,
    ),
    HobbyModel(
      id: 'gaming',
      nameKey: AppStrings.hobbyGaming,
      descriptionKey: AppStrings.hobbyGamingDesc,
      icon: Iconsax.game,
    ),
    HobbyModel(
      id: 'reading',
      nameKey: AppStrings.hobbyReading,
      descriptionKey: AppStrings.hobbyReadingDesc,
      icon: Iconsax.book,
    ),
    HobbyModel(
      id: 'music',
      nameKey: AppStrings.hobbyMusic,
      descriptionKey: AppStrings.hobbyMusicDesc,
      icon: Iconsax.music,
    ),
    HobbyModel(
      id: 'gym',
      nameKey: AppStrings.hobbyGym,
      descriptionKey: AppStrings.hobbyGymDesc,
      icon: Iconsax.activity,
    ),
  ];

  static const List<ProjectModel> projects = [
    ProjectModel(
      id: 'sport-hub',
      titleKey: AppStrings.projectSportTitle,
      categoryKey: AppStrings.projectSportCategory,
      descriptionKey: AppStrings.projectSportDesc,
      type: ProjectType.mobile,
      technologyKeys: ['flutter', 'firebase'],
      githubUrl: AppConstants.sportHubDemo,
      demoUrl: AppConstants.sportHubDemo,
    ),
    ProjectModel(
      id: 'taskflow',
      titleKey: AppStrings.projectTaskTitle,
      categoryKey: AppStrings.projectTaskCategory,
      descriptionKey: AppStrings.projectTaskDesc,
      type: ProjectType.mobile,
      technologyKeys: ['flutter', 'cloud_firestore', 'riverpod'],
      githubUrl: AppConstants.taskFlowDemo,
      demoUrl: AppConstants.taskFlowDemo,
    ),
    ProjectModel(
      id: 'foodie',
      titleKey: AppStrings.projectFoodieTitle,
      categoryKey: AppStrings.projectFoodieCategory,
      descriptionKey: AppStrings.projectFoodieDesc,
      type: ProjectType.mobile,
      technologyKeys: ['flutter', 'api'],
      githubUrl: AppConstants.foodieDemo,
      demoUrl: AppConstants.foodieDemo,
    ),
    ProjectModel(
      id: 'finance-tracker',
      titleKey: AppStrings.projectFinanceTitle,
      categoryKey: AppStrings.projectFinanceCategory,
      descriptionKey: AppStrings.projectFinanceDesc,
      type: ProjectType.tools,
      technologyKeys: ['flutter', 'hive', 'charts'],
      githubUrl: AppConstants.financeTrackerDemo,
      demoUrl: AppConstants.financeTrackerDemo,
    ),
    ProjectModel(
      id: 'chatify',
      titleKey: AppStrings.projectChatifyTitle,
      categoryKey: AppStrings.projectChatifyCategory,
      descriptionKey: AppStrings.projectChatifyDesc,
      type: ProjectType.mobile,
      technologyKeys: ['flutter', 'firebase', 'cloud_firestore'],
      githubUrl: AppConstants.chatifyDemo,
      demoUrl: AppConstants.chatifyDemo,
    ),
    ProjectModel(
      id: 'portfolio',
      titleKey: AppStrings.projectPortfolioTitle,
      categoryKey: AppStrings.projectPortfolioCategory,
      descriptionKey: AppStrings.projectPortfolioDesc,
      type: ProjectType.web,
      technologyKeys: ['flutter', 'web', 'responsive'],
      githubUrl: AppConstants.portfolioDemo,
      demoUrl: AppConstants.portfolioDemo,
    ),
  ];

  static const List<ToolModel> tools = [
    ToolModel(id: 'vscode', name: 'VS Code', iconKey: 'vscode'),
    ToolModel(id: 'android', name: 'Android Studio', iconKey: 'android_studio'),
    ToolModel(id: 'figma', name: 'Figma', iconKey: 'figma'),
    ToolModel(id: 'postman', name: 'Postman', iconKey: 'postman'),
    ToolModel(id: 'github', name: 'GitHub', iconKey: 'github'),
    ToolModel(id: 'firebase', name: 'Firebase', iconKey: 'firebase'),
    ToolModel(id: 'docker', name: 'Docker', iconKey: 'docker'),
    ToolModel(id: 'jira', name: 'Jira', iconKey: 'jira'),
    ToolModel(id: 'notion', name: 'Notion', iconKey: 'notion'),
  ];

  static const List<ApproachStepModel> approach = [
    ApproachStepModel(
      id: 'understand',
      titleKey: AppStrings.approachUnderstand,
      descriptionKey: AppStrings.approachUnderstandDesc,
      icon: Iconsax.search_normal,
    ),
    ApproachStepModel(
      id: 'plan',
      titleKey: AppStrings.approachPlan,
      descriptionKey: AppStrings.approachPlanDesc,
      icon: Iconsax.code,
    ),
    ApproachStepModel(
      id: 'test',
      titleKey: AppStrings.approachTest,
      descriptionKey: AppStrings.approachTestDesc,
      icon: Iconsax.check,
    ),
    ApproachStepModel(
      id: 'deploy',
      titleKey: AppStrings.approachDeploy,
      descriptionKey: AppStrings.approachDeployDesc,
      icon: Iconsax.flash,
    ),
  ];

  static const List<LearningItemModel> learning = [
    LearningItemModel(
      id: 'animations',
      nameKey: AppStrings.learningAnimations,
      level: 70,
    ),
    LearningItemModel(
      id: 'architecture',
      nameKey: AppStrings.learningArchitecture,
      level: 65,
    ),
    LearningItemModel(id: 'web', nameKey: AppStrings.learningWeb, level: 50),
    LearningItemModel(id: 'go', nameKey: AppStrings.learningGo, level: 30),
  ];
}
