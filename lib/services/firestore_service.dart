import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/note.dart';
import '../utils/constants.dart';

/// Service for handling Firestore operations
class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get reference to user's notes collection
  CollectionReference _notesCollection(String userId) {
    return _firestore
        .collection(AppConstants.usersCollection)
        .doc(userId)
        .collection(AppConstants.notesCollection);
  }

  /// Stream of all notes for a user
  Stream<List<Note>> getNotes(String userId) {
    return _notesCollection(userId)
        .orderBy('modifiedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Note.fromMap(doc.id, userId, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  /// Stream of notes filtered by category
  Stream<List<Note>> getNotesByCategory(String userId, String category) {
    // Fetches all notes (ordered by modifiedAt) and filters them in memory.
    // This avoids needing a composite index in Firestore for every category + sort combination.
    return getNotes(userId).map((notes) {
      if (category == 'All') return notes;
      return notes.where((note) => note.category == category).toList();
    });
  }

  /// Create a new note
  Future<void> createNote({
    required String userId,
    required String title,
    required String body,
    required String category,
  }) async {
    final now = DateTime.now();
    await _notesCollection(userId).add({
      'title': title,
      'body': body,
      'category': category,
      'createdAt': Timestamp.fromDate(now),
      'modifiedAt': Timestamp.fromDate(now),
    });
  }

  /// Update an existing note
  Future<void> updateNote({
    required String userId,
    required String noteId,
    required String title,
    required String body,
    required String category,
  }) async {
    await _notesCollection(userId).doc(noteId).update({
      'title': title,
      'body': body,
      'category': category,
      'modifiedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Delete a note
  Future<void> deleteNote({
    required String userId,
    required String noteId,
  }) async {
    await _notesCollection(userId).doc(noteId).delete();
  }
}
