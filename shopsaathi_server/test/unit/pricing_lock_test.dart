import 'package:test/test.dart';
import 'package:shopsaathi_server/src/services/pricing_service.dart';

void main() {
  group('PricingService (effective-dated price locking)', () {
    test('Sugar updated ₹45 -> ₹50/kg at 9:00 AM; 8:30 AM stays ₹45, 9:15 AM uses ₹50', () {
      final t800 = DateTime.utc(2026, 12, 19, 2, 30); // 8:00 AM IST
      final t900 = DateTime.utc(2026, 12, 19, 3, 30); // 9:00 AM IST

      final history = [
        EffectivePriceRecord(
          itemId: 1,
          sellPricePerUnitPaise: 4500,
          costPricePerUnitPaise: 4000,
          effectiveFrom: t800,
          createdBy: 'Raju garu',
        ),
        EffectivePriceRecord(
          itemId: 1,
          sellPricePerUnitPaise: 5000,
          costPricePerUnitPaise: 4300,
          effectiveFrom: t900,
          createdBy: 'Raju garu',
        ),
      ];

      final bill830 = PricingService.getPriceAt(1, DateTime.utc(2026, 12, 19, 3, 0), history);
      final bill915 = PricingService.getPriceAt(1, DateTime.utc(2026, 12, 19, 3, 45), history);

      expect(bill830?.sellPricePerUnitPaise, 4500);
      expect(bill915?.sellPricePerUnitPaise, 5000);
    });
  });
}
