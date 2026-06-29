import 'package:cloud_firestore/cloud_firestore.dart';

class TryOnHistoryModel {
  final String id;
  final String userId;
  final String originalImageUrl;
  final String garmentImageUrl;
  final String generatedImageUrl;
  final DateTime createdAt;
  final String category;
  final String garmentName;
  final String status; // 'processing', 'completed', 'failed'

  TryOnHistoryModel({
    required this.id,
    required this.userId,
    required this.originalImageUrl,
    required this.garmentImageUrl,
    required this.generatedImageUrl,
    required this.createdAt,
    required this.category,
    required this.garmentName,
    this.status = 'completed',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'originalImageUrl': originalImageUrl,
      'garmentImageUrl': garmentImageUrl,
      'generatedImageUrl': generatedImageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
      'category': category,
      'garmentName': garmentName,
      'status': status,
    };
  }

  factory TryOnHistoryModel.fromMap(Map<String, dynamic> map) {
    return TryOnHistoryModel(
      id: map['id'] as String,
      userId: map['userId'] as String,
      originalImageUrl: map['originalImageUrl'] as String,
      garmentImageUrl: map['garmentImageUrl'] as String,
      generatedImageUrl: map['generatedImageUrl'] as String,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      category: map['category'] as String,
      garmentName: map['garmentName'] as String,
      status: map['status'] as String? ?? 'completed',
    );
  }

  TryOnHistoryModel copyWith({
    String? id,
    String? userId,
    String? originalImageUrl,
    String? garmentImageUrl,
    String? generatedImageUrl,
    DateTime? createdAt,
    String? category,
    String? garmentName,
    String? status,
  }) {
    return TryOnHistoryModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      originalImageUrl: originalImageUrl ?? this.originalImageUrl,
      garmentImageUrl: garmentImageUrl ?? this.garmentImageUrl,
      generatedImageUrl: generatedImageUrl ?? this.generatedImageUrl,
      createdAt: createdAt ?? this.createdAt,
      category: category ?? this.category,
      garmentName: garmentName ?? this.garmentName,
      status: status ?? this.status,
    );
  }
}
