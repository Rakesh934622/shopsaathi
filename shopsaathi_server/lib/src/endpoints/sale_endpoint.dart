import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/pricing_service.dart';
import '../services/quantity_resolver.dart';

class SaleEndpoint extends Endpoint {
  /// Commits a sale with price-locked SaleLine snapshots and StockMovements.
  Future<Sale> commitSale(
    Session session, {
    required int shopId,
    required List<SaleLine> draftLines,
    required String source,
    required String paymentMode,
    int? customerId,
    String? clientOpId,
  }) async {
    if (clientOpId != null) {
      final existing = await Sale.db.findFirstRow(
        session,
        where: (t) => t.clientOpId.equals(clientOpId),
      );
      if (existing != null) return existing;
    }

    if (draftLines.isEmpty) {
      throw ArgumentError('A sale must contain at least one line');
    }
    if (paymentMode != 'cash' && paymentMode != 'credit') {
      throw ArgumentError('paymentMode must be cash or credit');
    }
    if (paymentMode == 'credit' && customerId == null) {
      throw ArgumentError('Credit sales require a customerId');
    }

    final now = DateTime.now().toUtc();
    var totalPaise = 0;
    final lockedLines = <SaleLine>[];

    for (final line in draftLines) {
      final item = await Item.db.findById(session, line.itemId);
      if (item == null) {
        throw Exception('Item ${line.itemId} not found');
      }
      final prices = await ItemPrice.db.find(
        session,
        where: (t) => t.itemId.equals(line.itemId),
      );
      final currentPrice = PricingService.getPriceAt(
        line.itemId,
        now,
        prices
            .map((p) => EffectivePriceRecord(
                  itemId: p.itemId,
                  sellPricePerUnitPaise: p.sellPricePerUnitPaise,
                  costPricePerUnitPaise: p.costPricePerUnitPaise,
                  effectiveFrom: p.effectiveFrom,
                  createdBy: p.createdBy,
                ))
            .toList(),
      );
      if (currentPrice == null) {
        throw Exception('No active price for item ${line.itemId}');
      }

      final math = QuantityResolver.resolveFromQuantity(
        qtyBase: line.qtyBase,
        sellPricePerUnitPaise: currentPrice.sellPricePerUnitPaise,
        costPricePerUnitPaise: currentPrice.costPricePerUnitPaise,
        baseUnit: item.baseUnit,
      );
      totalPaise += math.lineTotalPaise;
      lockedLines.add(
        SaleLine(
          saleId: 0,
          itemId: line.itemId,
          qtyBase: math.qtyBase,
          unitPriceSnapshotPaise: math.unitPriceSnapshotPaise,
          costPriceSnapshotPaise: math.costPriceSnapshotPaise,
          lineTotalPaise: math.lineTotalPaise,
        ),
      );
    }

    final sale = await Sale.db.insertRow(
      session,
      Sale(
        shopId: shopId,
        createdAt: now,
        source: source,
        customerId: customerId,
        paymentMode: paymentMode,
        totalPaise: totalPaise,
        isReversal: false,
        clientOpId: clientOpId,
      ),
    );

    for (final l in lockedLines) {
      l.saleId = sale.id!;
      await SaleLine.db.insertRow(session, l);
      await StockMovement.db.insertRow(
        session,
        StockMovement(
          shopId: shopId,
          itemId: l.itemId,
          deltaBase: -l.qtyBase,
          reason: 'sale',
          refId: sale.id!,
          createdAt: now,
        ),
      );
    }

    if (paymentMode == 'credit' && customerId != null) {
      await KhataEntry.db.insertRow(
        session,
        KhataEntry(
          shopId: shopId,
          customerId: customerId,
          type: 'credit',
          amountPaise: totalPaise,
          refSaleId: sale.id!,
          note: 'Credit sale #${sale.id}',
          createdAt: now,
        ),
      );
    }

    return sale;
  }

  /// 5-second Undo: creates a reversing Sale + StockMovements (never hard deletes).
  Future<Sale> reverseSale(Session session, int saleId) async {
    final original = await Sale.db.findById(session, saleId);
    if (original == null) throw Exception('Sale $saleId not found');
    if (original.isReversal) {
      throw StateError('Cannot reverse a reversal sale');
    }
    if (original.reversedBySaleId != null) return original;

    final now = DateTime.now().toUtc();
    final reversal = await Sale.db.insertRow(
      session,
      Sale(
        shopId: original.shopId,
        createdAt: now,
        source: original.source,
        customerId: original.customerId,
        paymentMode: original.paymentMode,
        totalPaise: -original.totalPaise,
        isReversal: true,
      ),
    );

    original.reversedBySaleId = reversal.id!;
    await Sale.db.updateRow(session, original);

    final lines = await SaleLine.db.find(
      session,
      where: (t) => t.saleId.equals(saleId),
    );
    for (final l in lines) {
      await StockMovement.db.insertRow(
        session,
        StockMovement(
          shopId: original.shopId,
          itemId: l.itemId,
          deltaBase: l.qtyBase,
          reason: 'reversal',
          refId: reversal.id!,
          note: 'Undo sale #$saleId',
          createdAt: now,
        ),
      );
    }

    // Reverse any khata credit created by the original credit sale.
    final creditEntries = await KhataEntry.db.find(
      session,
      where: (t) => t.refSaleId.equals(saleId) & t.type.equals('credit'),
    );
    for (final entry in creditEntries) {
      await KhataEntry.db.insertRow(
        session,
        KhataEntry(
          shopId: original.shopId,
          customerId: entry.customerId,
          type: 'reversal',
          amountPaise: entry.amountPaise,
          refSaleId: reversal.id!,
          reversedEntryId: entry.id,
          note: 'Reversal of sale #$saleId',
          createdAt: now,
        ),
      );
    }
    return reversal;
  }
}
