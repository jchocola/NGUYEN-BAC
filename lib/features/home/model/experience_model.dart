/// Represents an entry in the career timeline.
class ExperienceModel {
  final String id;
  final String periodKey;
  final String titleKey;
  final String placeKey;
  final String descriptionKey;

  const ExperienceModel({
    required this.id,
    required this.periodKey,
    required this.titleKey,
    required this.placeKey,
    required this.descriptionKey,
  });
}
