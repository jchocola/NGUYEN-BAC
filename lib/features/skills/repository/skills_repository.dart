import '../../../core/data/local_portfolio_repository.dart';
import '../model/skill_model.dart';

abstract class SkillsRepository {
  Future<List<SkillModel>> getSkills();
}

class SkillsRepositoryImpl implements SkillsRepository {
  @override
  Future<List<SkillModel>> getSkills() async {
    return LocalPortfolioRepository.skills;
  }
}
