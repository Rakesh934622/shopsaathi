import 'package:test/test.dart';
import 'package:shopsaathi_server/src/services/ledger_service.dart';

void main() {
  group('LedgerService (append-only khata)', () {
    test('Suresh +₹400 credit, -₹200 payment = ₹200 balance; reversal restores balance', () {
      final now = DateTime.utc(2026, 12, 19, 12, 0);
      final entries = <KhataEntryRecord>[
        KhataEntryRecord(
          id: 1,
          customerId: 10,
          type: KhataEntryType.credit,
          amountPaise: 40000,
          createdAt: now,
        ),
        KhataEntryRecord(
          id: 2,
          customerId: 10,
          type: KhataEntryType.payment,
          amountPaise: 20000,
          createdAt: now.add(const Duration(minutes: 5)),
        ),
      ];

      expect(LedgerService.computePendingBalancePaise(10, entries), 20000);

      final rev = LedgerService.createReversal(
        newId: 3,
        target: entries[1],
        now: now.add(const Duration(minutes: 6)),
      );
      entries.add(rev);

      expect(LedgerService.computePendingBalancePaise(10, entries), 40000);
    });
  });
}
