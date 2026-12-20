import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/ledger_service.dart';

class KhataEndpoint extends Endpoint {
  Future<Customer> createCustomer(Session session, Customer customer) async {
    return Customer.db.insertRow(session, customer);
  }

  Future<List<Customer>> listCustomers(Session session, int shopId) async {
    return Customer.db.find(
      session,
      where: (t) => t.shopId.equals(shopId),
      orderBy: (t) => t.name,
    );
  }

  Future<int> getPendingBalancePaise(Session session, int customerId) async {
    final entries = await KhataEntry.db.find(
      session,
      where: (t) => t.customerId.equals(customerId),
    );
    return LedgerService.computePendingBalancePaise(
      customerId,
      entries.map(_toRecord).toList(),
    );
  }

  Future<KhataEntry> addCredit(
    Session session, {
    required int shopId,
    required int customerId,
    required int amountPaise,
    String? note,
    String? clientOpId,
  }) async {
    if (amountPaise <= 0) {
      throw ArgumentError('amountPaise must be positive');
    }
    if (clientOpId != null) {
      final existing = await KhataEntry.db.findFirstRow(
        session,
        where: (t) => t.clientOpId.equals(clientOpId),
      );
      if (existing != null) return existing;
    }
    return KhataEntry.db.insertRow(
      session,
      KhataEntry(
        shopId: shopId,
        customerId: customerId,
        type: 'credit',
        amountPaise: amountPaise,
        note: note,
        createdAt: DateTime.now().toUtc(),
        clientOpId: clientOpId,
      ),
    );
  }

  Future<KhataEntry> recordPayment(
    Session session, {
    required int shopId,
    required int customerId,
    required int amountPaise,
    String? note,
    String? clientOpId,
  }) async {
    if (amountPaise <= 0) {
      throw ArgumentError('amountPaise must be positive');
    }
    if (clientOpId != null) {
      final existing = await KhataEntry.db.findFirstRow(
        session,
        where: (t) => t.clientOpId.equals(clientOpId),
      );
      if (existing != null) return existing;
    }
    return KhataEntry.db.insertRow(
      session,
      KhataEntry(
        shopId: shopId,
        customerId: customerId,
        type: 'payment',
        amountPaise: amountPaise,
        note: note,
        createdAt: DateTime.now().toUtc(),
        clientOpId: clientOpId,
      ),
    );
  }

  Future<KhataEntry> reverseEntry(Session session, int entryId) async {
    final target = await KhataEntry.db.findById(session, entryId);
    if (target == null) throw Exception('KhataEntry $entryId not found');
    final reversal = LedgerService.createReversal(
      newId: 0,
      target: _toRecord(target),
      now: DateTime.now().toUtc(),
    );
    return KhataEntry.db.insertRow(
      session,
      KhataEntry(
        shopId: target.shopId,
        customerId: target.customerId,
        type: 'reversal',
        amountPaise: reversal.amountPaise,
        reversedEntryId: target.id!,
        note: 'Reversal of #${target.id}',
        createdAt: reversal.createdAt,
      ),
    );
  }

  KhataEntryRecord _toRecord(KhataEntry e) => KhataEntryRecord(
        id: e.id!,
        customerId: e.customerId,
        type: switch (e.type) {
          'payment' => KhataEntryType.payment,
          'reversal' => KhataEntryType.reversal,
          _ => KhataEntryType.credit,
        },
        amountPaise: e.amountPaise,
        reversedEntryId: e.reversedEntryId,
        createdAt: e.createdAt,
      );
}
