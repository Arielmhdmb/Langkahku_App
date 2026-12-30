// progress_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class ProgressModel {
  final String id; // format: {uid}_{tutorialId}
  final String userId;
  final String tutorialId;
  final int lastStep;
  final bool isCompleted;
  final DateTime? updatedAt;

  ProgressModel({
    required this.id,
    required this.userId,
    required this.tutorialId,
    this.lastStep = 1,
    this.isCompleted = false,
    this.updatedAt,
  });

  factory ProgressModel.fromMap(Map<String, dynamic> map, String documentId) {
    final rawDate = map['updatedAt'];
    return ProgressModel(
      id: documentId,
      userId: map['userId'] ?? '',
      tutorialId: map['tutorialId'] ?? '',
      lastStep: (map['lastStep'] ?? 1) as int,
      isCompleted: map['isCompleted'] ?? false,
      updatedAt: rawDate is Timestamp ? rawDate.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'tutorialId': tutorialId,
      'lastStep': lastStep,
      'isCompleted': isCompleted,
      'updatedAt': updatedAt != null
          ? Timestamp.fromDate(updatedAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}