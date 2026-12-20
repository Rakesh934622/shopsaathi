import 'package:test/test.dart';
import 'package:shopsaathi_server/src/services/unit_normalizer.dart';

void main() {
  group('UnitNormalizer', () {
    test('Colloquial units normalize to base grams', () {
      expect(UnitNormalizer.normalize(1, 'pav')?.qtyBase, 250);
      expect(UnitNormalizer.normalize(1, 'aadha kilo')?.qtyBase, 500);
      expect(UnitNormalizer.normalize(1, 'quarter')?.qtyBase, 250);
      expect(UnitNormalizer.normalize(2, 'kg')?.qtyBase, 2000);
      expect(UnitNormalizer.normalize(15, 'L')?.qtyBase, 15000);
      expect(UnitNormalizer.normalize(1, 'dozen')?.qtyBase, 12);
    });

    test('Friendly unit formatting', () {
      expect(UnitNormalizer.formatFriendly(12400, 'g'), '12.4 kg');
      expect(UnitNormalizer.formatFriendly(600, 'g'), '600 g');
      expect(UnitNormalizer.formatFriendly(15000, 'ml'), '15 L');
    });
  });
}
