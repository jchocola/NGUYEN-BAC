import '../../../core/data/local_portfolio_repository.dart';
import '../../home/model/experience_model.dart';
import '../../home/model/hobby_model.dart';

/// Home feature aggregates several data types.
class HomeRepository {
  Future<List<ExperienceModel>> getExperiences() async =>
      LocalPortfolioRepository.experiences;

  Future<List<HobbyModel>> getHobbies() async =>
      LocalPortfolioRepository.hobbies;
}
