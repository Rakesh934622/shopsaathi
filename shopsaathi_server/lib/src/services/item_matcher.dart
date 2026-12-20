/// Matches raw spoken/OCR item names against 3-language item names & aliases.
/// Returns either a confident match or top-3 suggestions for user disambiguation.
class MatchableItem {
  final int id;
  final String nameEn;
  final String nameTe;
  final String nameHi;
  final List<String> aliases;
  final String baseUnit;

  const MatchableItem({
    required this.id,
    required this.nameEn,
    required this.nameTe,
    required this.nameHi,
    required this.aliases,
    required this.baseUnit,
  });
}

class ItemMatchResult {
  final MatchableItem? matchedItem;
  final List<MatchableItem> topSuggestions;
  final double confidence;

  const ItemMatchResult({
    required this.matchedItem,
    required this.topSuggestions,
    required this.confidence,
  });
}

class ItemMatcher {
  const ItemMatcher._();

  static ItemMatchResult match(String rawName, List<MatchableItem> catalog) {
    final query = rawName.trim().toLowerCase();
    if (query.isEmpty || catalog.isEmpty) {
      return const ItemMatchResult(matchedItem: null, topSuggestions: [], confidence: 0.0);
    }

    final scored = <({MatchableItem item, double score})>[];
    for (final item in catalog) {
      final candidates = [
        item.nameEn.toLowerCase(),
        item.nameTe.toLowerCase(),
        item.nameHi.toLowerCase(),
        ...item.aliases.map((a) => a.toLowerCase()),
      ];

      double best = 0.0;
      for (final c in candidates) {
        if (c == query) {
          best = 1.0;
          break;
        }
        if (c.contains(query) || query.contains(c)) {
          final ratio = (query.length < c.length ? query.length / c.length : c.length / query.length);
          final s = 0.75 + 0.2 * ratio;
          if (s > best) best = s;
        } else {
          final sim = _diceSimilarity(query, c);
          if (sim > best) best = sim;
        }
      }
      scored.add((item: item, score: best));
    }

    scored.sort((a, b) => b.score.compareTo(a.score));
    final top = scored.first;
    final top3 = scored.take(3).map((e) => e.item).toList();

    if (top.score >= 0.78) {
      return ItemMatchResult(matchedItem: top.item, topSuggestions: top3, confidence: top.score);
    }
    return ItemMatchResult(matchedItem: null, topSuggestions: top3, confidence: top.score);
  }

  static double _diceSimilarity(String a, String b) {
    if (a.length < 2 || b.length < 2) return a == b ? 1.0 : 0.0;
    final bigramsA = <String>{};
    for (var i = 0; i < a.length - 1; i++) {
      bigramsA.add(a.substring(i, i + 2));
    }
    final bigramsB = <String>{};
    for (var i = 0; i < b.length - 1; i++) {
      bigramsB.add(b.substring(i, i + 2));
    }
    final intersection = bigramsA.intersection(bigramsB).length;
    return (2.0 * intersection) / (bigramsA.length + bigramsB.length);
  }
}
