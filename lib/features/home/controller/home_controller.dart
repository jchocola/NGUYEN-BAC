import 'package:flutter/foundation.dart';

import '../../home/model/experience_model.dart';
import '../../home/model/hobby_model.dart';
import '../repository/home_repository.dart';

/// Aggregates home-page supporting data.
class HomeController extends ChangeNotifier {
  HomeController(this._repository);

  final HomeRepository _repository;

  List<ExperienceModel> _experiences = [];
  List<HobbyModel> _hobbies = [];

  List<ExperienceModel> get experiences => _experiences;
  List<HobbyModel> get hobbies => _hobbies;

  Future<void> load() async {
    try {
      final results = await Future.wait([
        _repository.getExperiences(),
        _repository.getHobbies(),
      ]);
      _experiences = results[0] as List<ExperienceModel>;
      _hobbies = results[1] as List<HobbyModel>;
      notifyListeners();
    } catch (e) {
      // Local static data; failure is unexpected.
    }
  }
}
