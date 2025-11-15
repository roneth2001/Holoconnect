// lib/services/professional_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/professional_model.dart';

class ProfessionalService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// -------------------------
  /// CREATE PROFESSIONAL PROFILE
  /// -------------------------
  Future<bool> createProfessionalProfile(String userId, ProfessionalAccountModel model) async {
    try {
      await _db.collection('professional_profiles').doc(userId).set(model.toMap());
      return true;
    } catch (e) {
      print("Error creating professional profile: $e");
      return false;
    }
  }

  /// -------------------------
  /// UPDATE PROFESSIONAL PROFILE
  /// -------------------------
  Future<bool> updateProfessionalProfile(String userId, ProfessionalAccountModel model) async {
    try {
      await _db.collection('professional_profiles').doc(userId).update(model.toMap());
      return true;
    } catch (e) {
      print("Error updating professional profile: $e");
      return false;
    }
  }

  /// -------------------------
  /// GET PROFESSIONAL PROFILE
  /// -------------------------
  Future<ProfessionalAccountModel?> getProfessionalProfile(String userId) async {
    try {
      DocumentSnapshot snap =
          await _db.collection('professional_profiles').doc(userId).get();

      if (!snap.exists) return null;

      return ProfessionalAccountModel.fromMap(snap.data() as Map<String, dynamic>);
    } catch (e) {
      print("Error fetching professional profile: $e");
      return null;
    }
  }

  /// -------------------------
  /// DELETE PROFESSIONAL PROFILE
  /// -------------------------
  Future<bool> deleteProfessionalProfile(String userId) async {
    try {
      await _db.collection('professional_profiles').doc(userId).delete();
      return true;
    } catch (e) {
      print("Error deleting professional profile: $e");
      return false;
    }
  }

  /// -------------------------
  /// STREAM PROFESSIONAL PROFILE (REALTIME)
  /// -------------------------
  Stream<ProfessionalAccountModel?> professionalProfileStream(String userId) {
    return _db.collection('professional_profiles').doc(userId).snapshots().map((snap) {
      if (!snap.exists) return null;
      return ProfessionalAccountModel.fromMap(snap.data() as Map<String, dynamic>);
    });
  }

  /// -------------------------
  /// SEARCH PROFESSIONAL PROFILES
  /// (name, skills, profession)
  /// -------------------------
  Future<List<ProfessionalAccountModel>> searchProfessionals(String keyword) async {
    try {
      QuerySnapshot query = await _db
          .collection('professional_profiles')
          .where('keywords', arrayContains: keyword.toLowerCase())
          .get();

      return query.docs
          .map((doc) => ProfessionalAccountModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print("Error searching professionals: $e");
      return [];
    }
  }
}
