import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class WebhookEndpoint extends Endpoint {
  /// Receives parsed WhatsApp reply from n8n W4 and updates Customer promise badge.
  Future<void> onWhatsAppReply(
    Session session, {
    required int shopId,
    required String fromPhone,
    required String rawText,
    required String intent,
    required double confidence,
    DateTime? parsedPromiseDate,
  }) async {
    final customer = await Customer.db.findFirstRow(
      session,
      where: (t) => t.shopId.equals(shopId) & t.phone.equals(fromPhone),
    );

    final now = DateTime.now().toUtc();
    await WhatsAppInbound.db.insertRow(
      session,
      WhatsAppInbound(
        shopId: shopId,
        customerId: customer?.id,
        fromPhone: fromPhone,
        rawText: rawText,
        parsedPromiseDate: parsedPromiseDate,
        intent: intent,
        confidence: confidence,
        reviewed: confidence >= 0.75 && intent != 'ambiguous',
        receivedAt: now,
      ),
    );

    if (customer == null) return;

    if (intent == 'opt_out' || rawText.trim().toUpperCase() == 'STOP') {
      customer.optedOut = true;
      await Customer.db.updateRow(session, customer);
      return;
    }

    if (intent == 'promise_to_pay' && confidence >= 0.75 && parsedPromiseDate != null) {
      customer.promisedDate = parsedPromiseDate;
      customer.promisedText = rawText;
      await Customer.db.updateRow(session, customer);
    }
  }
}
