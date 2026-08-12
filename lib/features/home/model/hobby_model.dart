import 'package:flutter/material.dart';

/// Represents a hobby shown in the "Beyond Code" section.
class HobbyModel {
  final String id;
  final String nameKey;
  final String descriptionKey;
  final IconData icon;

  const HobbyModel({
    required this.id,
    required this.nameKey,
    required this.descriptionKey,
    required this.icon,
  });
}
