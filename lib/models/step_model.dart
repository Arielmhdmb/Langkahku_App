class StepModel {
  final String id;
  final int stepNumber;
  final String title;
  final String description;
  final String imageUrl;
  final String tips;
  final String warning;

  StepModel({
    required this.id,
    required this.stepNumber,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.tips = '',
    this.warning = '',
  });

  factory StepModel.fromMap(Map<String, dynamic> map, String documentId) {
    return StepModel(
      id: documentId,
      stepNumber: (map['stepNumber'] ?? 0) as int,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      tips: map['tips'] ?? '',
      warning: map['warning'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'stepNumber': stepNumber,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'tips': tips,
      'warning': warning,
    };
  }
}