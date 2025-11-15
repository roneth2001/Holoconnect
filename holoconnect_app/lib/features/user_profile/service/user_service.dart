import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';
import '../models/user_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ───────────────────────────────────────────────
  // GET USER BY UID
  // ───────────────────────────────────────────────
  Future<UserModel?> getUserByUid(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        return UserModel.fromDocument(doc);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  // ───────────────────────────────────────────────
  // GET ALL USERS
  // ───────────────────────────────────────────────
  Future<List<UserModel>> getAllUsers() async {
    try {
      final snapshot = await _firestore.collection('users').get();
      return snapshot.docs.map((doc) => UserModel.fromDocument(doc)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // ───────────────────────────────────────────────
  // GET PROFESSIONAL ACCOUNTS
  // ───────────────────────────────────────────────
  Future<List<ProfessionalAccountModel>> getProfessionalAccounts() async {
    try {
      final snapshot = await _firestore.collection('professional_accounts').get();
      return snapshot.docs
          .map((doc) => ProfessionalAccountModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  // ───────────────────────────────────────────────
  // SEARCH PROFESSIONAL ACCOUNTS BY TITLE
  // ───────────────────────────────────────────────
  Future<List<ProfessionalAccountModel>> searchByTitle(String keyword) async {
    try {
      final snapshot = await _firestore
          .collection('professional_accounts')
          .where('keywords', arrayContains: keyword.toLowerCase())
          .get();

      return snapshot.docs
          .map((doc) => ProfessionalAccountModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  // ───────────────────────────────────────────────
  // UPDATE USER PROFILE
  // ───────────────────────────────────────────────
  Future<void> updateUserProfile({
    required String uid,
    required String name,
    required String phone,
    required String address,
    required String email,
    required String facebook,
    required String instagram,
    required String twitter,
    required String linkedin,
    required String github,
  }) async {
    try {
      await _firestore.collection('users').doc(uid).update({
        "name": name.trim(),
        "phone": phone.trim(),
        "address": address.trim(),
        "email": email.trim(),
        "facebook": facebook.trim(),
        "instagram": instagram.trim(),
        "twitter": twitter.trim(),
        "linkedin": linkedin.trim(),
        "github": github.trim(),
      });
    } catch (e) {
      rethrow;
    }
  }
}
