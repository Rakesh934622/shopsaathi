import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import '../reminders/reminder_draft_sheet.dart';
import 'promise_badge.dart';

class KhataCardScreen extends StatelessWidget {
  final int customerId;

  const KhataCardScreen({super.key, required this.customerId});

  Future<void> _promptAmount(BuildContext context, String type, String title) async {
    final ctrl = TextEditingController();
    final state = context.read<ShopState>();
    final amountRs = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: const InputDecoration(prefixText: '₹ ', border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, double.tryParse(ctrl.text)),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (amountRs != null && amountRs > 0) {
      await state.addKhataEntry(customerId, type, (amountRs * 100).round(), type == 'credit' ? 'Credit' : 'Payment');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ShopState>();
    final customer = state.customerById(customerId);

    return Scaffold(
      appBar: AppBar(title: Text(customer.name)),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(14),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        Formatters.inr(customer.pendingBalancePaise),
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFE65100)),
                      ),
                      if (customer.promisedBadge != null) PromiseBadge(label: customer.promisedBadge!),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _promptAmount(context, 'credit', l10n.addCredit),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade700, foregroundColor: Colors.white),
                          child: Text(l10n.addCredit),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _promptAmount(context, 'payment', l10n.recordPayment),
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
                          child: Text(l10n.recordPayment),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            final bal = Formatters.inr(customer.pendingBalancePaise);
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => ReminderDraftSheet(
                                recipientName: customer.name,
                                initialDraft: 'నమస్తే ${customer.name} గారు, మీ ఖాతా బ్యాలెన్స్ $bal ఉంది. వీలైనప్పుడు పంపగలరు. - శ్రీ లక్ష్మి కిరాణా',
                              ),
                            );
                          },
                          icon: const Icon(Icons.chat),
                          label: Text(l10n.remind),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => state.simulateCustomerReply(customerId, 'Repu morning istha anna'),
                          icon: const Icon(Icons.reply),
                          label: const Text('Sim Reply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: customer.entries.length,
              itemBuilder: (context, index) {
                final e = customer.entries[index];
                final isCredit = e.type == 'credit';
                return ListTile(
                  leading: Icon(
                    isCredit ? Icons.arrow_upward : Icons.arrow_downward,
                    color: isCredit ? Colors.red.shade700 : Colors.green.shade700,
                  ),
                  title: Text(e.note),
                  trailing: Text(
                    '${isCredit ? '+' : '−'}${Formatters.inr(e.amountPaise)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: isCredit ? Colors.red.shade700 : Colors.green.shade700,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
