/// Movement-sum stock calculation.
/// Current stock = sum(deltaBase) across all StockMovement records for an item.
class StockMovementRecord {
  final int itemId;
  final int deltaBase;
  final String reason; // 'sale', 'stock_in', 'adjust', 'reversal'
  final DateTime createdAt;

  const StockMovementRecord({
    required this.itemId,
    required this.deltaBase,
    required this.reason,
    required this.createdAt,
  });
}

class StockService {
  const StockService._();

  static int computeCurrentStock(int itemId, List<StockMovementRecord> movements) {
    var total = 0;
    for (final m in movements) {
      if (m.itemId == itemId) {
        total += m.deltaBase;
      }
    }
    return total;
  }

  static bool isLowStock(int currentStockBase, int lowStockThresholdBase) {
    return currentStockBase <= lowStockThresholdBase;
  }
}
