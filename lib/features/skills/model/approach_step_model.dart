import 'package:flutter/material.dart';

/// Represents a step in the "My Approach" methodology.
class ApproachStepModel {
  final String id;
  final String titleKey;
  final String descriptionKey;
  final IconData icon;

  const ApproachStepModel({
    required this.id,
    required this.titleKey,
    required this.descriptionKey,
    required this.icon,
  });
}
