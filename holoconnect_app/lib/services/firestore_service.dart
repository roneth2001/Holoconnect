// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._internal();

  static final FirestoreService instance = FirestoreService._internal();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get a document once
  Future<DocumentSnapshot<Map<String, dynamic>>> getDocument(String path) {
    return _db.doc(path).get();
  }

  // Set document (create/overwrite)
  Future<void> setDocument(
    String path,
    Map<String, dynamic> data, {
    bool merge = false,
  }) async {
    await _db.doc(path).set(
          data,
          SetOptions(merge: merge),
        );
  }

  // Update document fields
  Future<void> updateDocument(String path, Map<String, dynamic> data) async {
    await _db.doc(path).update(data);
  }

  // Delete document
  Future<void> deleteDocument(String path) async {
    await _db.doc(path).delete();
  }

  // Stream a document in real-time
  Stream<DocumentSnapshot<Map<String, dynamic>>> streamDocument(String path) {
    return _db.doc(path).snapshots();
  }

  // Stream a collection in real-time
  Stream<QuerySnapshot<Map<String, dynamic>>> streamCollection(String path) {
    return _db.collection(path).snapshots();
  }

  // Run a simple query
  Future<QuerySnapshot<Map<String, dynamic>>> queryCollection({
    required String path,
    String? field,
    dynamic isEqualTo,
  }) {
    if (field == null) {
      return _db.collection(path).get();
    }
    return _db.collection(path).where(field, isEqualTo: isEqualTo).get();
  }
}
