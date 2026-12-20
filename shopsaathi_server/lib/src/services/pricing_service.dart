/// Effective-dated price lookup.
/// Guarantees that editing a price never alters historical bills.
class EffectivePriceRecord {
  final int itemId;
  final int sellPricePerUnitPaise; // per 1000 g/ml or per 1 pc
  final int costPricePerUnitPaise;
  final DateTime effectiveFrom;
  final String createdBy;

  const EffectivePriceRecord({
    required this.itemId,
    required this.sellPricePerUnitPaise,
    required this.costPricePerUnitPaise,
    required this.effectiveFrom,
    required this.createdBy,
  });
}

class PricingService {
  const PricingService._();

  /// Returns the latest price whose [effectiveFrom] <= [atTime].
  static EffectivePriceRecord? getPriceAt(
    int itemId,
    DateTime atTime,
    List<EffectivePriceRecord> history,
  ) {
    EffectivePriceRecord? best;
    for (final p in history) {
      if (p.itemId != itemId) continue;
      if (p.effectiveFrom.isAfter(atTime)) continue;
      if (best == null || p.effectiveFrom.isAfter(best.effectiveFrom)) {
        best = p;
      }
    }
    return best;
  }
}
