import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';

class UserController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ───────────────────────────────────────────────
  // GET ALL USERS
  // ───────────────────────────────────────────────
  Future<List<AuthModel>> getAllUsers() async {
    final snapshot = await _firestore.collection('users').get();
    return snapshot.docs.map((doc) => AuthModel.fromDocument(doc)).toList();
  }

  // ───────────────────────────────────────────────
  // GET PROFESSIONAL ACCOUNTS
  // ───────────────────────────────────────────────
  Future<List<ProfessionalAccountModel>> getProfessionalAccounts() async {
    final snapshot = await _firestore.collection('professional_accounts').get();
    return snapshot.docs
        .map((doc) => ProfessionalAccountModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // ───────────────────────────────────────────────
  // SEARCH PROFESSIONAL ACCOUNTS BY TITLE
  // ───────────────────────────────────────────────
  Future<List<ProfessionalAccountModel>> searchByTitle(String keyword) async {
    final snapshot = await _firestore
        .collection('professional_accounts')
        .where('keywords', arrayContains: keyword.toLowerCase())
        .get();

    return snapshot.docs
        .map((doc) => ProfessionalAccountModel.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // ───────────────────────────────────────────────
  // GET USER BY UID
  // ───────────────────────────────────────────────
  Future<AuthModel?> getUserByUid(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      return AuthModel.fromDocument(doc);
    }
    return null;
  }

  Future<void> createProfessionalAccount(ProfessionalAccountModel account) async {
  await _firestore
      .collection('professional_accounts')
      .doc(account.uid)
      .set(account.toMap());
  }
  Future<void> updateProfessionalAccount(ProfessionalAccountModel account) async {
    await _firestore
        .collection('professional_accounts')
        .doc(account.uid)
        .update(account.toMap());
  }

  Future<void> updateHasProfessionalAccount(String uid) async {
    await _firestore.collection('users').doc(uid).update({
      "hasProfessionalAccount": true,
      "updatedAt": DateTime.now(),
    });
  }

}
