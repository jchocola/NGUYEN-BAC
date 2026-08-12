import 'package:flutter/foundation.dart';

import '../model/project_model.dart';
import '../repository/projects_repository.dart';

/// Page-level state for the Projects feature (RULE.md §6).
class ProjectsController extends ChangeNotifier {
  ProjectsController(this._repository);

  final ProjectsRepository _repository;

  List<ProjectModel> _projects = [];
  ProjectType? _selectedType;
  bool _loading = false;
  String? _error;

  List<ProjectModel> get projects => _projects;
  ProjectType? get selectedType => _selectedType;
  bool get loading => _loading;
  String? get error => _error;

  List<ProjectModel> get filteredProjects {
    if (_selectedType == null) return _projects;
    return _projects.where((p) => p.type == _selectedType).toList();
  }

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      _projects = await _repository.getProjects();
    } catch (e) {
      _error = 'Failed to load projects';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void selectType(ProjectType? type) {
    _selectedType = type;
    notifyListeners();
  }
}
