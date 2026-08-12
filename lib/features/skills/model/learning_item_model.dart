/// Represents a "currently learning" topic with progress.
class LearningItemModel {
  final String id;
  final String nameKey;
  final double level;

  const LearningItemModel({
    required this.id,
    required this.nameKey,
    required this.level,
  });
}
