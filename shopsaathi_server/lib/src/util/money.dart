/// Integer paise helpers to avoid floating-point rounding errors.
class Money {
  const Money._();

  /// Converts rupees (e.g. 50 or 45.50) to integer paise (5000, 4550).
  static int rupeesToPaise(num rupees) => (rupees * 100).round();

  /// Formats integer paise with Indian digit grouping (e.g. 124500 -> ₹1,245.00 or ₹1,245).
  static String formatInr(int paise, {bool showDecimals = false}) {
    final isNegative = paise < 0;
    final absPaise = paise.abs();
    final rupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;

    final grouped = _indianGroup(rupees);
    final dec = (showDecimals || remPaise != 0)
        ? '.${remPaise.toString().padLeft(2, '0')}'
        : '';
    return '${isNegative ? '-' : ''}₹$grouped$dec';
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
    if (rest.isNotEmpty) {
      parts.insert(0, rest);
    }
    return '${parts.join(',')},$last3';
  }
}
