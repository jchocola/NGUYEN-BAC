import 'package:flutter/material.dart';

import '../../../core/utils/app_logger.dart';
import '../../../core/utils/app_validators.dart';
import '../model/social_link_model.dart';
import '../repository/social_links_repository.dart';

/// Form + social state for the Contact feature (RULE.md §41).
class ContactController extends ChangeNotifier {
  ContactController(this._repository);

  final SocialLinksRepository _repository;

  List<SocialLinkModel> _socialLinks = [];

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  String? nameError;
  String? emailError;
  String? subjectError;
  String? messageError;

  bool _sending = false;
  bool _sent = false;
  String? _error;

  List<SocialLinkModel> get socialLinks => _socialLinks;
  bool get sending => _sending;
  bool get sent => _sent;
  String? get error => _error;

  Future<void> load() async {
    try {
      _socialLinks = await _repository.getSocialLinks();
      notifyListeners();
    } catch (e) {
      AppLogger.error('Failed to load social links', e);
    }
  }

  bool validate() {
    nameError = AppValidators.required(nameController.text);
    emailError = AppValidators.email(emailController.text);
    subjectError = AppValidators.required(subjectController.text);
    messageError = AppValidators.required(messageController.text);
    notifyListeners();
    return nameError == null &&
        emailError == null &&
        subjectError == null &&
        messageError == null;
  }

  /// Simulated submission — replace with a real API call later.
  Future<void> submit() async {
    if (!validate()) return;

    _sending = true;
    _sent = false;
    _error = null;
    notifyListeners();

    try {
      await Future<void>.delayed(const Duration(milliseconds: 900));
      _sent = true;
      clearForm();
    } catch (e) {
      _error = 'Something went wrong. Please try again.';
      AppLogger.error('Contact form submit failed', e);
    } finally {
      _sending = false;
      notifyListeners();
    }
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    subjectController.clear();
    messageController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }
}
