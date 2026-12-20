import 'package:flutter_test/flutter_test.dart';
import 'package:shopsaathi_flutter/core/utils/formatters.dart';

void main() {
  test('Indian currency formatter formats paise correctly', () {
    expect(Formatters.inr(3000), '₹30');
    expect(Formatters.inr(124500), '₹1,245');
    expect(Formatters.inr(6350), '₹63.50');
  });

  test('Friendly unit formatter converts base grams and ml', () {
    expect(Formatters.friendlyQty(12400, 'g'), '12.4 kg');
    expect(Formatters.friendlyQty(600, 'g'), '600 g');
    expect(Formatters.friendlyQty(15000, 'ml'), '15 L');
  });
}
