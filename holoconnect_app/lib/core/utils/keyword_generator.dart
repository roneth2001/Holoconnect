class KeywordGenerator {
  /// Generates searchable keywords from a given text
  /// Example:
  /// "Software Engineer" ->
  /// ["s", "so", "sof", "soft", ..., "software", "e", "en", ..., "engineer"]
  static List<String> generateKeywords(String text) {
    text = text.toLowerCase().trim();

    List<String> keywords = [];
    List<String> words = text.split(" ");

    for (var word in words) {
      String current = "";
      for (int i = 0; i < word.length; i++) {
        current += word[i];
        keywords.add(current);
      }
    }

    keywords.add(text); // full text
    return keywords.toSet().toList(); // remove duplicates
  }
}
