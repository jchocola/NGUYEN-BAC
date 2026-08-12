import '../../../core/data/local_portfolio_repository.dart';
import '../model/approach_step_model.dart';
import '../model/learning_item_model.dart';
import '../model/tool_model.dart';

class SkillsExtrasRepository {
  Future<List<ToolModel>> getTools() async => LocalPortfolioRepository.tools;

  Future<List<ApproachStepModel>> getApproachSteps() async =>
      LocalPortfolioRepository.approach;

  Future<List<LearningItemModel>> getLearningItems() async =>
      LocalPortfolioRepository.learning;
}
