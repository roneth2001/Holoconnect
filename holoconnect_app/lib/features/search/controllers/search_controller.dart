import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:holoconnect_app/features/auth/models/auth_models.dart';
import 'package:holoconnect_app/features/professional/models/professional_model.dart';

class SearchResultModel {
  final ProfessionalAccountModel professional;
  final AuthModel user;

  SearchResultModel({
    required this.professional,
    required this.user,
  });
}

class SearchController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  bool isLoading = false;
  List<SearchResultModel> results = [];

  // -------------------------------------------
  // 🔍 Generate searchable keywords
  // -------------------------------------------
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

  // -------------------------------------------
  // 🔍 SEARCH FUNCTION
  // -------------------------------------------
  Future<List<SearchResultModel>> search(String query) async {
    query = query.trim().toLowerCase();

    isLoading = true;
    results = [];

    try {
      // 1️⃣ Search in professional_accounts
      final proSnap = await _firestore
          .collection('professional_accounts')
          .where('keywords', arrayContains: query)
          .get();

      List<ProfessionalAccountModel> professionals =
          proSnap.docs.map((doc) => ProfessionalAccountModel.fromMap(doc.data())).toList();

      // 2️⃣ Fetch each user's AuthModel
      for (var pro in professionals) {
        final userDoc =
            await _firestore.collection('users').doc(pro.uid).get();

        if (!userDoc.exists) continue;

        final user = AuthModel.fromDocument(
          userDoc,
        );

        // 3️⃣ Combine both into a single object
        results.add(SearchResultModel(
          professional: pro,
          user: user,
        ));
      }

      return results;
    } finally {
      isLoading = false;
    }
  }
}
