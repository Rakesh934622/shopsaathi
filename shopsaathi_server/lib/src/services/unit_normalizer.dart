/// Normalizes spoken/OCR units (kg/g, L/ml, pcs/dozen, colloquial terms)
/// into integer base units: 'g', 'ml', or 'pcs'.
class NormalizedQuantity {
  final int qtyBase;
  final String baseUnit; // 'g', 'ml', 'pcs'

  const NormalizedQuantity({required this.qtyBase, required this.baseUnit});
}

class UnitNormalizer {
  const UnitNormalizer._();

  static const Map<String, int> colloquialWeightGrams = {
    'pav': 250,
    'paav': 250,
    'paavu': 250,
    'quarter': 250,
    'aadha kilo': 500,
    'adha kilo': 500,
    'ara kilo': 500,
    'half kilo': 500,
    'half kg': 500,
    'dedh kilo': 1500,
  };

  static NormalizedQuantity? normalize(double qty, String rawUnit, {String expectedBaseUnit = 'g'}) {
    final u = rawUnit.trim().toLowerCase();

    if (colloquialWeightGrams.containsKey(u)) {
      final baseGrams = colloquialWeightGrams[u]!;
      final multiplier = qty <= 0 ? 1.0 : qty;
      return NormalizedQuantity(
        qtyBase: (baseGrams * multiplier).round(),
        baseUnit: expectedBaseUnit == 'ml' ? 'ml' : 'g',
      );
    }

    switch (u) {
      case 'kg':
      case 'kilo':
      case 'kilogram':
      case 'kilograms':
        return NormalizedQuantity(qtyBase: (qty * 1000).round(), baseUnit: 'g');
      case 'g':
      case 'gm':
      case 'gms':
      case 'gram':
      case 'grams':
        return NormalizedQuantity(qtyBase: qty.round(), baseUnit: 'g');
      case 'l':
      case 'ltr':
      case 'litre':
      case 'liter':
      case 'litres':
      case 'liters':
        return NormalizedQuantity(qtyBase: (qty * 1000).round(), baseUnit: 'ml');
      case 'ml':
      case 'millilitre':
      case 'milliliter':
        return NormalizedQuantity(qtyBase: qty.round(), baseUnit: 'ml');
      case 'dozen':
      case 'doz':
        return NormalizedQuantity(qtyBase: (qty * 12).round(), baseUnit: 'pcs');
      case 'pc':
      case 'pcs':
      case 'piece':
      case 'pieces':
      case 'pack':
      case 'packet':
      case 'pkt':
        return NormalizedQuantity(qtyBase: qty.round(), baseUnit: 'pcs');
      default:
        return null;
    }
  }

  /// Friendly display (e.g., 12400 g -> '12.4 kg', 600 g -> '600 g').
  static String formatFriendly(int qtyBase, String baseUnit) {
    if (baseUnit == 'g') {
      if (qtyBase.abs() >= 1000) {
        final kg = qtyBase / 1000.0;
        final text = kg % 1 == 0 ? kg.toInt().toString() : kg.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
        return '$text kg';
      }
      return '$qtyBase g';
    }
    if (baseUnit == 'ml') {
      if (qtyBase.abs() >= 1000) {
        final l = qtyBase / 1000.0;
        final text = l % 1 == 0 ? l.toInt().toString() : l.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
        return '$text L';
      }
      return '$qtyBase ml';
    }
    return '$qtyBase pcs';
  }
}
