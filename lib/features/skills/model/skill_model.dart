/// Represents a skill with its proficiency level (0-100).
class SkillModel {
  final String id;
  final String nameKey;
  final String descriptionKey;
  final double level;
  final String iconKey;
  final bool isPrimary;

  const SkillModel({
    required this.id,
    required this.nameKey,
    required this.descriptionKey,
    required this.level,
    required this.iconKey,
    this.isPrimary = false,
  });
}
