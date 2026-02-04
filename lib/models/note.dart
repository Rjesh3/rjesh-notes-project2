import 'package:cloud_firestore/cloud_firestore.dart';

/// Note model representing a user's note
class Note {
  final String noteId;
  final String userId;
  final String title;
  final String body;
  final String category;
  final DateTime createdAt;
  final DateTime modifiedAt;

  Note({
    required this.noteId,
    required this.userId,
    required this.title,
    required this.body,
    required this.category,
    required this.createdAt,
    required this.modifiedAt,
  });

  /// Convert Note to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'body': body,
      'category': category,
      'createdAt': Timestamp.fromDate(createdAt),
      'modifiedAt': Timestamp.fromDate(modifiedAt),
    };
  }

  /// Create Note from Firestore document
  factory Note.fromMap(String noteId, String userId, Map<String, dynamic> map) {
    return Note(
      noteId: noteId,
      userId: userId,
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      category: map['category'] ?? 'Personal',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      modifiedAt: (map['modifiedAt'] as Timestamp).toDate(),
    );
  }

  /// Create a copy of Note with updated fields
  Note copyWith({
    String? noteId,
    String? userId,
    String? title,
    String? body,
    String? category,
    DateTime? createdAt,
    DateTime? modifiedAt,
  }) {
    return Note(
      noteId: noteId ?? this.noteId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      modifiedAt: modifiedAt ?? this.modifiedAt,
    );
  }
}
