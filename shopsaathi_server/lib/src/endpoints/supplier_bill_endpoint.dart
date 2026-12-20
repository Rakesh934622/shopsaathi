import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/n8n_client.dart';

class SupplierBillEndpoint extends Endpoint {
  final N8nClient _n8n = N8nClient();

  /// Submits a supplier bill photo to n8n W2 for OCR + LLM line extraction.
  /// Never auto-commits stock; returns pending SupplierBill for user confirmation.
  Future<SupplierBill> submitBillPhoto(
    Session session, {
    required int shopId,
    required String imageUrl,
    required String imageBase64,
    String? supplierName,
  }) async {
    final w2 = await _n8n.postWebhook('w2-supplier-bill-ocr', {
      'shopId': shopId,
      'imageBase64': imageBase64,
    });

    return SupplierBill.db.insertRow(
      session,
      SupplierBill(
        shopId: shopId,
        supplierName: supplierName,
        imageUrl: imageUrl,
        ocrJson: jsonEncode(w2),
        status: 'pending',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Commits confirmed stock-in movements from a SupplierBill.
  Future<SupplierBill> confirmStockIn(
    Session session, {
    required int billId,
    required List<StockMovement> confirmedMovements,
  }) async {
    final bill = await SupplierBill.db.findById(session, billId);
    if (bill == null) throw Exception('SupplierBill $billId not found');
    if (bill.status == 'confirmed') return bill;
    if (bill.status == 'rejected') {
      throw StateError('SupplierBill $billId was rejected');
    }

    final now = DateTime.now().toUtc();
    for (final m in confirmedMovements) {
      if (m.deltaBase == 0) continue;
      await StockMovement.db.insertRow(
        session,
        StockMovement(
          shopId: bill.shopId,
          itemId: m.itemId,
          deltaBase: m.deltaBase.abs(),
          reason: 'stock_in',
          refId: bill.id!,
          note: 'Supplier bill #${bill.id}',
          createdAt: now,
        ),
      );
    }

    bill.status = 'confirmed';
    bill.confirmedAt = now;
    return SupplierBill.db.updateRow(session, bill);
  }
}
