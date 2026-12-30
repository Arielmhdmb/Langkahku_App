// favorite_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class FavoriteModel {
  final String id; // format: {uid}_{tutorialId}
  final String userId;
  final String tutorialId;
  final DateTime? addedAt;

  FavoriteModel({
    required this.id,
    required this.userId,
    required this.tutorialId,
    this.addedAt,
  });

  factory FavoriteModel.fromMap(Map<String, dynamic> map, String documentId) {
    final rawDate = map['addedAt'];
    return FavoriteModel(
      id: documentId,
      userId: map['userId'] ?? '',
      tutorialId: map['tutorialId'] ?? '',
      addedAt: rawDate is Timestamp ? rawDate.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'tutorialId': tutorialId,
      'addedAt': addedAt != null
          ? Timestamp.fromDate(addedAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}