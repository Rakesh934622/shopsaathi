import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/stock_service.dart';

class StockEndpoint extends Endpoint {
  Future<int> getItemStockBase(Session session, int itemId) async {
    final rows = await StockMovement.db.find(
      session,
      where: (t) => t.itemId.equals(itemId),
    );
    return StockService.computeCurrentStock(
      itemId,
      rows
          .map((m) => StockMovementRecord(
                itemId: m.itemId,
                deltaBase: m.deltaBase,
                reason: m.reason,
                createdAt: m.createdAt,
              ))
          .toList(),
    );
  }

  Future<StockMovement> adjustStock(
    Session session, {
    required int shopId,
    required int itemId,
    required int deltaBase,
    required String reason,
    String? note,
  }) async {
    return StockMovement.db.insertRow(
      session,
      StockMovement(
        shopId: shopId,
        itemId: itemId,
        deltaBase: deltaBase,
        reason: reason,
        note: note,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
