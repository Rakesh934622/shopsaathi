/// Append-only Khata (credit ledger) domain service.
/// Edits and deletes are disallowed; corrections must be reversing entries.
enum KhataEntryType { credit, payment, reversal }

class KhataEntryRecord {
  final int id;
  final int customerId;
  final KhataEntryType type;
  final int amountPaise; // always positive; direction determined by type + reversedEntryId
  final int? reversedEntryId;
  final DateTime createdAt;

  const KhataEntryRecord({
    required this.id,
    required this.customerId,
    required this.type,
    required this.amountPaise,
    this.reversedEntryId,
    required this.createdAt,
  });
}

class LedgerService {
  const LedgerService._();

  /// Computes pending balance in paise: sum(credits) - sum(payments) adjusted for reversals.
  static int computePendingBalancePaise(
    int customerId,
    List<KhataEntryRecord> entries,
  ) {
    final byId = {for (final e in entries) e.id: e};
    var balance = 0;
    for (final e in entries) {
      if (e.customerId != customerId) continue;
      switch (e.type) {
        case KhataEntryType.credit:
          balance += e.amountPaise;
          break;
        case KhataEntryType.payment:
          balance -= e.amountPaise;
          break;
        case KhataEntryType.reversal:
          final original = e.reversedEntryId != null ? byId[e.reversedEntryId] : null;
          if (original?.type == KhataEntryType.payment) {
            balance += e.amountPaise;
          } else {
            balance -= e.amountPaise;
          }
          break;
      }
    }
    return balance;
  }

  /// Creates an append-only reversal entry for an existing entry.
  static KhataEntryRecord createReversal({
    required int newId,
    required KhataEntryRecord target,
    required DateTime now,
  }) {
    if (target.type == KhataEntryType.reversal) {
      throw StateError('Cannot reverse a reversal entry');
    }
    return KhataEntryRecord(
      id: newId,
      customerId: target.customerId,
      type: KhataEntryType.reversal,
      amountPaise: target.amountPaise,
      reversedEntryId: target.id,
      createdAt: now,
    );
  }
}
