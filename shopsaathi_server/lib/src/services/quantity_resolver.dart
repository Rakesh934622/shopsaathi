/// Authoritative forward & reverse calculation in integer paise and base units.
/// Example (Reverse): ₹30 sugar at ₹50/kg -> 3000 paise / 5000 paise/kg * 1000 g = 600 g.
/// Example (Forward): 450 g toor dal at ₹140/kg -> 450 * 14000 / 1000 = 6300 paise (₹63).
class ResolvedLineMath {
  final int qtyBase;
  final int lineTotalPaise;
  final int unitPriceSnapshotPaise;
  final int costPriceSnapshotPaise;

  const ResolvedLineMath({
    required this.qtyBase,
    required this.lineTotalPaise,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
  });
}

class QuantityResolver {
  const QuantityResolver._();

  static int _unitDivisor(String baseUnit) {
    return (baseUnit == 'g' || baseUnit == 'ml') ? 1000 : 1;
  }

  /// Reverse calculation: customer specifies money [amountPaise].
  static ResolvedLineMath resolveFromMoney({
    required int amountPaise,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required String baseUnit,
  }) {
    if (sellPricePerUnitPaise <= 0) {
      throw ArgumentError('Selling price must be positive');
    }
    if (amountPaise <= 0) {
      throw ArgumentError('Amount must be positive');
    }
    final divisor = _unitDivisor(baseUnit);
    final qtyBase = ((amountPaise * divisor) / sellPricePerUnitPaise).round();
    return ResolvedLineMath(
      qtyBase: qtyBase,
      lineTotalPaise: amountPaise,
      unitPriceSnapshotPaise: sellPricePerUnitPaise,
      costPriceSnapshotPaise: costPricePerUnitPaise,
    );
  }

  /// Forward calculation: customer specifies quantity [qtyBase].
  static ResolvedLineMath resolveFromQuantity({
    required int qtyBase,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required String baseUnit,
  }) {
    if (sellPricePerUnitPaise <= 0) {
      throw ArgumentError('Selling price must be positive');
    }
    if (qtyBase <= 0) {
      throw ArgumentError('Quantity must be positive');
    }
    final divisor = _unitDivisor(baseUnit);
    final lineTotalPaise = ((qtyBase * sellPricePerUnitPaise) / divisor).round();
    return ResolvedLineMath(
      qtyBase: qtyBase,
      lineTotalPaise: lineTotalPaise,
      unitPriceSnapshotPaise: sellPricePerUnitPaise,
      costPriceSnapshotPaise: costPricePerUnitPaise,
    );
  }
}
