/// Profit calculation using locked SaleLine price/cost snapshots.
class SaleLineSnapshot {
  final int qtyBase;
  final String baseUnit; // 'g', 'ml', 'pcs'
  final int unitPriceSnapshotPaise;
  final int costPriceSnapshotPaise;
  final bool isReversed;

  const SaleLineSnapshot({
    required this.qtyBase,
    required this.baseUnit,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
    this.isReversed = false,
  });
}

class ProfitService {
  const ProfitService._();

  static int computeEstimatedProfitPaise(List<SaleLineSnapshot> lines) {
    var profit = 0;
    for (final line in lines) {
      if (line.isReversed) continue;
      final divisor = (line.baseUnit == 'g' || line.baseUnit == 'ml') ? 1000 : 1;
      final marginPerUnit = line.unitPriceSnapshotPaise - line.costPriceSnapshotPaise;
      profit += ((marginPerUnit * line.qtyBase) / divisor).round();
    }
    return profit;
  }
}
