import 'package:test/test.dart';
import 'package:shopsaathi_server/src/services/quantity_resolver.dart';

void main() {
  group('QuantityResolver', () {
    test('Reverse calculation: ₹30 sugar at ₹50/kg = 600 g', () {
      final res = QuantityResolver.resolveFromMoney(
        amountPaise: 3000,
        sellPricePerUnitPaise: 5000,
        costPricePerUnitPaise: 4200,
        baseUnit: 'g',
      );
      expect(res.qtyBase, 600);
      expect(res.lineTotalPaise, 3000);
      expect(res.unitPriceSnapshotPaise, 5000);
      expect(res.costPriceSnapshotPaise, 4200);
    });

    test('Forward calculation: 450 g toor dal at ₹140/kg = ₹63', () {
      final res = QuantityResolver.resolveFromQuantity(
        qtyBase: 450,
        sellPricePerUnitPaise: 14000,
        costPricePerUnitPaise: 12500,
        baseUnit: 'g',
      );
      expect(res.qtyBase, 450);
      expect(res.lineTotalPaise, 6300);
    });
  });
}
