class Tutorial {
  const Tutorial({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.difficulty,
    this.summary = '',
    this.updatedAt = '',
    this.steps = const [],
  });

  final String id;
  final String categoryId;
  final String title;
  final String difficulty;
  final String summary;
  final String updatedAt;
  final List<TutorialStep> steps;
}

class TutorialStep {
  const TutorialStep({
    required this.title,
    required this.description,
    this.tip,
  });

  final String title;
  final String description;
  final String? tip;
}
