import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';

class ProfessionalController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ------------------------------
  // Generate Keywords for Search
  // ------------------------------
  List<String> _generateKeywords(String text) {
    final words = text.toLowerCase().split(' ');
    final keywords = <String>{};

    for (var word in words) {
      for (int i = 1; i <= word.length; i++) {
        keywords.add(word.substring(0, i));
      }
    }
    return keywords.toList();
  }

  // ------------------------------
  // Create Professional Account
  // ------------------------------
  Future<void> createProfessionalAccount({
    required String uid,
    required String title,
    required String description,
  }) async {
    final keywords = _generateKeywords("$title $description");

    final professionalData = {
      "uid": uid,
      "title": title.trim(),
      "description": description.trim(),
      "keywords": keywords,
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    };

    // Save to Firestore
    await _firestore.collection('professional_accounts').doc(uid).set(professionalData);

    // Mark user as having a professional account
    await _firestore.collection('users').doc(uid).update({
      "hasProfessionalAccount": true,
    });
  }

  // ------------------------------
  // Update Professional Account
  // ------------------------------
  Future<void> updateProfessionalAccount(ProfessionalAccountModel model) async {
    final keywords = _generateKeywords("${model.title} ${model.description}");

    await _firestore.collection('professional_accounts').doc(model.uid).update({
      "title": model.title.trim(),
      "description": model.description.trim(),
      "keywords": keywords,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  // ------------------------------
  // Fetch Professional Account
  // ------------------------------
  Future<ProfessionalAccountModel?> getProfessionalAccount(String uid) async {
    final doc = await _firestore.collection('professional_accounts').doc(uid).get();

    if (!doc.exists) return null;

    return ProfessionalAccountModel.fromMap(doc.data()!);
  }

  // ------------------------------
  // Check if User Has Professional Account
  // ------------------------------
  Future<bool> hasProfessionalAccount(String uid) async {
    final userDoc = await _firestore.collection('users').doc(uid).get();
    return userDoc.data()?['hasProfessionalAccount'] == true;
  }

  // ------------------------------
  // Search By Title / Keywords
  // ------------------------------
  Future<List<ProfessionalAccountModel>> searchProfessionals(String query) async {
    query = query.toLowerCase().trim();

    final result = await _firestore
        .collection('professional_accounts')
        .where('keywords', arrayContains: query)
        .get();

    return result.docs
        .map((doc) => ProfessionalAccountModel.fromMap(doc.data()))
        .toList();
  }
}
