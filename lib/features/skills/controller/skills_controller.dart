import 'package:flutter/foundation.dart';

import '../model/skill_model.dart';
import '../repository/skills_repository.dart';

/// Holds skill state for the Skills feature (RULE.md §38).
class SkillsController extends ChangeNotifier {
  SkillsController(this._repository);

  final SkillsRepository _repository;

  List<SkillModel> _skills = [];

  List<SkillModel> get skills => _skills;

  List<SkillModel> get primarySkills =>
      _skills.where((s) => s.isPrimary).toList();

  Future<void> load() async {
    try {
      _skills = await _repository.getSkills();
      notifyListeners();
    } catch (e) {
      // Data is local/static; failure is unexpected but kept graceful.
    }
  }
}
