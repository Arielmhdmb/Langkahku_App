import 'package:cloud_firestore/cloud_firestore.dart';

class TutorialModel {
  final String id;
  final String title;
  final String description;
  final String categoryId;
  final String coverImage;
  final String difficulty;
  final String estimatedTime;
  final List<String> preparation;
  final List<String> keywords;
  final int totalSteps;
  final bool isPublished;
  final DateTime? updatedAt;

  TutorialModel({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryId,
    this.coverImage = '',
    required this.difficulty,
    required this.estimatedTime,
    this.preparation = const [],
    this.keywords = const [],
    required this.totalSteps,
    this.isPublished = false,
    this.updatedAt,
  });

  factory TutorialModel.fromMap(Map<String, dynamic> map, String documentId) {
    final rawDate = map['updatedAt'];
    DateTime? parsedDate;
    if (rawDate is Timestamp) {
      parsedDate = rawDate.toDate();
    } else if (rawDate is DateTime) {
      parsedDate = rawDate;
    }

    return TutorialModel(
      id: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      categoryId: map['categoryId'] ?? '',
      coverImage: map['coverImage'] ?? '',
      difficulty: map['difficulty'] ?? 'Mudah',
      estimatedTime: map['estimatedTime'] ?? '',
      preparation: List<String>.from(map['preparation'] ?? []),
      keywords: List<String>.from(map['keywords'] ?? []),
      totalSteps: (map['totalSteps'] ?? 0) as int,
      isPublished: map['isPublished'] ?? false,
      updatedAt: parsedDate,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'categoryId': categoryId,
      'coverImage': coverImage,
      'difficulty': difficulty,
      'estimatedTime': estimatedTime,
      'preparation': preparation,
      'keywords': keywords,
      'totalSteps': totalSteps,
      'isPublished': isPublished,
      'updatedAt': updatedAt != null
          ? Timestamp.fromDate(updatedAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}