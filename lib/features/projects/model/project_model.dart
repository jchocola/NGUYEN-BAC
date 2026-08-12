/// Types of projects used for filtering (RULE.md §27).
enum ProjectType { mobile, web, uiux, tools }

extension ProjectTypeLabel on ProjectType {
  String get key => switch (this) {
    ProjectType.mobile => 'mobile',
    ProjectType.web => 'web',
    ProjectType.uiux => 'ui',
    ProjectType.tools => 'tools',
  };
}

/// Represents a portfolio project (RULE.md §4.1).
class ProjectModel {
  final String id;
  final String titleKey;
  final String categoryKey;
  final String descriptionKey;
  final ProjectType type;
  final List<String> technologyKeys;
  final String? githubUrl;
  final String? demoUrl;

  const ProjectModel({
    required this.id,
    required this.titleKey,
    required this.categoryKey,
    required this.descriptionKey,
    required this.type,
    required this.technologyKeys,
    this.githubUrl,
    this.demoUrl,
  });
}
