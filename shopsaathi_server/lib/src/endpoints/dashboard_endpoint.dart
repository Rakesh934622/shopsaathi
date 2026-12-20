import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/profit_service.dart';
import '../services/stock_service.dart';
import '../util/time_ist.dart';

class DashboardEndpoint extends Endpoint {
  /// Returns the 9 PM Closing Check summary in a single call.
  Future<Map<String, dynamic>> getHomeSummary(Session session, int shopId) async {
    final startIst = TimeIst.startOfDayIst();
    final endIst = TimeIst.endOfDayIst();

    final todaySales = await Sale.db.find(
      session,
      where: (t) =>
          t.shopId.equals(shopId) &
          (t.createdAt >= startIst) &
          (t.createdAt < endIst) &
          t.reversedBySaleId.equals(null),
    );

    final totalSalesPaise = todaySales
        .where((s) => !s.isReversal)
        .fold<int>(0, (sum, s) => sum + s.totalPaise);

    final items = await Item.db.find(
      session,
      where: (t) => t.shopId.equals(shopId) & t.archived.equals(false),
    );
    final itemsById = {for (final i in items) i.id!: i};

    final profitSnapshots = <SaleLineSnapshot>[];
    for (final s in todaySales) {
      if (s.isReversal) continue;
      final lines = await SaleLine.db.find(
        session,
        where: (t) => t.saleId.equals(s.id!),
      );
      for (final l in lines) {
        final item = itemsById[l.itemId];
        profitSnapshots.add(
          SaleLineSnapshot(
            qtyBase: l.qtyBase,
            baseUnit: item?.baseUnit ?? 'g',
            unitPriceSnapshotPaise: l.unitPriceSnapshotPaise,
            costPriceSnapshotPaise: l.costPriceSnapshotPaise,
          ),
        );
      }
    }

    final estimatedProfitPaise = ProfitService.computeEstimatedProfitPaise(profitSnapshots);

    final movements = await StockMovement.db.find(
      session,
      where: (t) => t.shopId.equals(shopId),
    );
    final movementRecords = movements
        .map((m) => StockMovementRecord(
              itemId: m.itemId,
              deltaBase: m.deltaBase,
              reason: m.reason,
              createdAt: m.createdAt,
            ))
        .toList();

    final lowStockItemIds = <int>[];
    for (final item in items) {
      final stock = StockService.computeCurrentStock(item.id!, movementRecords);
      if (StockService.isLowStock(stock, item.lowStockThresholdBase)) {
        lowStockItemIds.add(item.id!);
      }
    }

    final customers = await Customer.db.find(
      session,
      where: (t) => t.shopId.equals(shopId) & t.promisedDate.notEquals(null),
    );

    return {
      'totalSalesPaise': totalSalesPaise,
      'estimatedProfitPaise': estimatedProfitPaise,
      'lowStockCount': lowStockItemIds.length,
      'lowStockItemIds': lowStockItemIds,
      'promisedCustomersCount': customers.length,
    };
  }
}
