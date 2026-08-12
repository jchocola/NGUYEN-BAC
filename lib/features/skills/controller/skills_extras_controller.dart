import 'package:flutter/foundation.dart';

import '../model/approach_step_model.dart';
import '../model/learning_item_model.dart';
import '../model/tool_model.dart';
import '../repository/skills_extras_repository.dart';

/// Holds tools / approach / learning state for the Skills page.
class SkillsExtrasController extends ChangeNotifier {
  SkillsExtrasController(this._repository);

  final SkillsExtrasRepository _repository;

  List<ToolModel> _tools = [];
  List<ApproachStepModel> _approachSteps = [];
  List<LearningItemModel> _learningItems = [];

  List<ToolModel> get tools => _tools;
  List<ApproachStepModel> get approachSteps => _approachSteps;
  List<LearningItemModel> get learningItems => _learningItems;

  Future<void> load() async {
    try {
      final results = await Future.wait([
        _repository.getTools(),
        _repository.getApproachSteps(),
        _repository.getLearningItems(),
      ]);
      _tools = results[0] as List<ToolModel>;
      _approachSteps = results[1] as List<ApproachStepModel>;
      _learningItems = results[2] as List<LearningItemModel>;
      notifyListeners();
    } catch (e) {
      // Local static data; failure is unexpected.
    }
  }
}
