import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // CREATE ACCOUNT (Signup)
  Future<String?> signupUser({
    required String name,
    required String phone,
    required String address,
    required String email,
    required String password,
    required String facebook,
    required String instagram,
    required String twitter,
    required String linkedin,
    required String github,
  }) async {
    try {
      // Create user in Firebase Auth
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      String uid = userCred.user!.uid;

      // Save user to Firestore
      await _firestore.collection('users').doc(uid).set({
        "uid": uid,
        "name": name.trim(),
        "phone": phone.trim(),
        "address": address.trim(),
        "email": email.trim(),
        "facebook": facebook.trim(),
        "instagram": instagram.trim(),
        "twitter": twitter.trim(),
        "linkedin": linkedin.trim(),
        "github": github.trim(),
        "createdAt": FieldValue.serverTimestamp(),
        "hasProfessionalAccount": false,
      });

      return null; 
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Something went wrong: $e";
    }
  }

  // LOGIN
  Future<String?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Something went wrong: $e";
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
  }

  // CURRENT USER STREAM
  Stream<User?> currentUser() => _auth.authStateChanges();

  // GET USER DATA
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserData() async {
    String uid = _auth.currentUser!.uid;
    return _firestore.collection('users').doc(uid).get();
  }

  // UPDATE USER PROFILE
    // UPDATE USER PROFILE
  Future<String?> updateUserProfile({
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
      // Update Firestore user document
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

      return null; // success
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Something went wrong: $e";
    }
  }


}
