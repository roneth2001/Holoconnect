  import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';

/// SEARCH RESULT COMBINATION MODEL
class SearchResultModel {
  final ProfessionalAccountModel professional;
  final AuthModel user;

  SearchResultModel({
    required this.professional,
    required this.user,
  });
}

/// SEARCH SERVICE
class SearchService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ------------------------------------------------------
  // Generate Search Keywords (used in professional accounts)
  // ------------------------------------------------------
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

  // ------------------------------------------------------
  // Fetch user by UID → returns AuthModel
  // ------------------------------------------------------
  Future<AuthModel?> getUserById(String uid) async {
    try {
      final doc = await _firestore.collection("users").doc(uid).get();

      if (doc.exists) {
        return AuthModel.fromDocument(
          doc,
        );
      }
    } catch (e) {
      print("Error fetching user by id: $e");
    }

    return null;
  }

  // ------------------------------------------------------
  // MAIN SEARCH FUNCTION
  // ------------------------------------------------------
  Future<List<SearchResultModel>> search(String query) async {
    query = query.trim().toLowerCase();

    if (query.isEmpty) return [];

    List<SearchResultModel> finalResults = [];

    try {
      // 1️⃣ Search professional accounts
      final proSnap = await _firestore
          .collection("professional_accounts")
          .where('keywords', arrayContains: query)
          .get();

      List<ProfessionalAccountModel> professionals = proSnap.docs
          .map((doc) => ProfessionalAccountModel.fromMap(doc.data()))
          .toList();

      // 2️⃣ Fetch user details for each pro account
      for (var pro in professionals) {
        final user = await getUserById(pro.uid);
        if (user != null) {
          finalResults.add(
            SearchResultModel(professional: pro, user: user),
          );
        }
      }

      return finalResults;
    } catch (e) {
      print("Search error: $e");
      return [];
    }
  }
}
