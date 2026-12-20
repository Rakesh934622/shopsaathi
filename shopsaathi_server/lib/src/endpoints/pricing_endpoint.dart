import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/pricing_service.dart';

class PricingEndpoint extends Endpoint {
  /// Appends a new effective-dated price version; never overwrites earlier prices.
  Future<ItemPrice> updatePrice(
    Session session, {
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required String createdBy,
    DateTime? effectiveFrom,
  }) async {
    if (sellPricePerUnitPaise <= 0) {
      throw ArgumentError('Selling price must be positive');
    }
    if (costPricePerUnitPaise < 0) {
      throw ArgumentError('Cost price cannot be negative');
    }
    return ItemPrice.db.insertRow(
      session,
      ItemPrice(
        itemId: itemId,
        sellPricePerUnitPaise: sellPricePerUnitPaise,
        costPricePerUnitPaise: costPricePerUnitPaise,
        effectiveFrom: (effectiveFrom ?? DateTime.now()).toUtc(),
        createdBy: createdBy,
      ),
    );
  }

  Future<List<ItemPrice>> getPriceHistory(Session session, int itemId) async {
    return ItemPrice.db.find(
      session,
      where: (t) => t.itemId.equals(itemId),
      orderBy: (t) => t.effectiveFrom,
      orderDescending: true,
    );
  }

  Future<ItemPrice?> getCurrentPrice(Session session, int itemId) async {
    final history = await getPriceHistory(session, itemId);
    final records = history
        .map((p) => EffectivePriceRecord(
              itemId: p.itemId,
              sellPricePerUnitPaise: p.sellPricePerUnitPaise,
              costPricePerUnitPaise: p.costPricePerUnitPaise,
              effectiveFrom: p.effectiveFrom,
              createdBy: p.createdBy,
            ))
        .toList();
    final current = PricingService.getPriceAt(itemId, DateTime.now().toUtc(), records);
    if (current == null) return null;
    return history.firstWhere((p) => p.effectiveFrom == current.effectiveFrom);
  }
}
