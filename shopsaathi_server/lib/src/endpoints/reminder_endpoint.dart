import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/n8n_client.dart';
import '../services/whatsapp_client.dart';
import '../util/money.dart';
import 'khata_endpoint.dart';

class ReminderEndpoint extends Endpoint {
  final N8nClient _n8n = N8nClient();

  /// Drafts a polite dues reminder via n8n W3. Never sends automatically.
  Future<MessageDraft> draftDuesReminder(Session session, int customerId) async {
    final customer = await Customer.db.findById(session, customerId);
    if (customer == null) throw Exception('Customer $customerId not found');
    if (customer.optedOut) {
      throw StateError('Customer has opted out of WhatsApp reminders');
    }

    // Frequency cap: max 1 reminder per customer per 3 days
    if (customer.lastRemindedAt != null &&
        DateTime.now().toUtc().difference(customer.lastRemindedAt!).inDays < 3) {
      throw StateError('Reminder frequency cap reached (1 per 3 days)');
    }

    final balancePaise = await KhataEndpoint().getPendingBalancePaise(session, customerId);
    if (balancePaise <= 0) {
      throw StateError('Customer has no pending dues to remind about');
    }
    final res = await _n8n.postWebhook('w3-dues-reminder-draft', {
      'customerName': customer.name,
      'balanceFormatted': Money.formatInr(balancePaise),
      'language': customer.language,
    });

    final draftText = (res['draftText'] ?? '').toString();
    return MessageDraft.db.insertRow(
      session,
      MessageDraft(
        shopId: customer.shopId,
        customerId: customerId,
        kind: 'dues_reminder',
        text: draftText,
        language: customer.language,
        status: 'draft',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Human-in-the-loop: only sends after shopkeeper explicitly taps Approve.
  Future<MessageDraft> approveAndSend(
    Session session, {
    required int draftId,
    String? editedText,
  }) async {
    final draft = await MessageDraft.db.findById(session, draftId);
    if (draft == null) throw Exception('Draft $draftId not found');
    if (draft.status == 'sent') {
      throw StateError('Draft $draftId was already sent');
    }
    if (draft.status == 'discarded') {
      throw StateError('Draft $draftId was discarded');
    }

    final now = DateTime.now().toUtc();
    if (editedText != null && editedText.trim().isNotEmpty) {
      draft.text = editedText.trim();
    }
    draft.status = 'approved';
    draft.approvedAt = now;
    await MessageDraft.db.updateRow(session, draft);

    if (draft.customerId == null) {
      draft.status = 'failed';
      await MessageDraft.db.updateRow(session, draft);
      return draft;
    }

    final customer = await Customer.db.findById(session, draft.customerId!);
    if (customer == null || customer.optedOut) {
      draft.status = 'failed';
      await MessageDraft.db.updateRow(session, draft);
      return draft;
    }

    final wa = WhatsAppClient.fromEnvironment();
    final sent = await wa.sendTextMessage(toPhone: customer.phone, text: draft.text);
    draft.status = sent ? 'sent' : 'failed';
    if (sent) {
      draft.sentAt = now;
      customer.lastRemindedAt = now;
      await Customer.db.updateRow(session, customer);
    }
    await MessageDraft.db.updateRow(session, draft);
    return draft;
  }

  Future<MessageDraft> discardDraft(Session session, int draftId) async {
    final draft = await MessageDraft.db.findById(session, draftId);
    if (draft == null) throw Exception('Draft $draftId not found');
    if (draft.status == 'sent') {
      throw StateError('Cannot discard a draft that was already sent');
    }
    draft.status = 'discarded';
    return MessageDraft.db.updateRow(session, draft);
  }
}
