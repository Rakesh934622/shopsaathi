/// Indian currency (paise -> ₹1,245) and friendly base-unit formatting (12400 g -> 12.4 kg).
class Formatters {
  const Formatters._();

  static String inr(int paise, {bool showDecimals = false}) {
    final isNeg = paise < 0;
    final abs = paise.abs();
    final rupees = abs ~/ 100;
    final rem = abs % 100;
    final grouped = _indianGroup(rupees);
    final dec = (showDecimals || rem != 0) ? '.${rem.toString().padLeft(2, '0')}' : '';
    return '${isNeg ? '-' : ''}₹$grouped$dec';
  }

  static String _indianGroup(int value) {
    final s = value.toString();
    if (s.length <= 3) return s;
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    return '${parts.join(',')},$last3';
  }

  static String friendlyQty(int qtyBase, String baseUnit) {
    if (baseUnit == 'g') {
      if (qtyBase.abs() >= 1000) {
        final kg = qtyBase / 1000.0;
        final text = kg % 1 == 0
            ? kg.toInt().toString()
            : kg.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
        return '$text kg';
      }
      return '$qtyBase g';
    }
    if (baseUnit == 'ml') {
      if (qtyBase.abs() >= 1000) {
        final l = qtyBase / 1000.0;
        final text = l % 1 == 0
            ? l.toInt().toString()
            : l.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
        return '$text L';
      }
      return '$qtyBase ml';
    }
    return '$qtyBase pcs';
  }

  static String unitLabel(String baseUnit) {
    if (baseUnit == 'g') return 'kg';
    if (baseUnit == 'ml') return 'L';
    return 'pc';
  }
}
