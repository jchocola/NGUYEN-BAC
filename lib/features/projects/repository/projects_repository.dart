import '../../../core/data/local_portfolio_repository.dart';
import '../model/project_model.dart';

/// Abstract project data access (RULE.md §39).
abstract class ProjectsRepository {
  Future<List<ProjectModel>> getProjects();
}

class ProjectsRepositoryImpl implements ProjectsRepository {
  @override
  Future<List<ProjectModel>> getProjects() async {
    return LocalPortfolioRepository.projects;
  }
}
