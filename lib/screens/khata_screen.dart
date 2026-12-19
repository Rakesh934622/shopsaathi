import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/shop_models.dart';
import '../state/shop_store.dart';
import '../theme/app_theme.dart';

class KhataScreen extends StatefulWidget {
  final ShopStore store;
  final VoidCallback onOpenChat;

  const KhataScreen({
    super.key,
    required this.store,
    required this.onOpenChat,
  });

  @override
  State<KhataScreen> createState() => _KhataScreenState();
}

class _KhataScreenState extends State<KhataScreen> {
  bool _sortByHighest = true;

  @override
  Widget build(BuildContext context) {
    final customers = List<Customer>.from(widget.store.customers);
    if (_sortByHighest) {
      customers.sort((a, b) => widget.store
          .customerBalancePaise(b.id)
          .compareTo(widget.store.customerBalancePaise(a.id)));
    }

    return Column(
      children: [
        // Header bar with Total Due + Sort + Add Customer
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.store.tr('totalKhata'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    AppStrings.formatRupees(
                      widget.store.totalOutstandingKhataPaise,
                    ),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.danger,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              ChoiceChip(
                label: Text(
                  _sortByHighest
                      ? widget.store.tr('sortHighest')
                      : widget.store.tr('sortOldest'),
                ),
                selected: true,
                onSelected: (_) =>
                    setState(() => _sortByHighest = !_sortByHighest),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                onPressed: () => _showAddCustomerDialog(context),
                icon: const Icon(Icons.person_add_alt_1_rounded),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: customers.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final c = customers[index];
              final balance = widget.store.customerBalancePaise(c.id);
              final entries = widget.store.entriesForCustomer(c.id);

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppTheme.primaryLight,
                            child: Text(
                              c.name[0],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryDark,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      c.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                      ),
                                    ),
                                    if (c.promisedLabel != null)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppTheme.successLight,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          c.promisedLabel!,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: AppTheme.success,
                                          ),
                                        ),
                                      ),
                                    if (c.optedOut)
                                      const Chip(
                                        label: Text('STOP',
                                            style: TextStyle(fontSize: 10)),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                  ],
                                ),
                                Text(
                                  '${AppStrings.maskPhone(c.phone)}${c.locality != null ? ' • ${c.locality}' : ''}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textSecondary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                balance > 0
                                    ? AppStrings.formatRupees(balance)
                                    : widget.store.tr('settled'),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: balance > 0
                                      ? AppTheme.danger
                                      : AppTheme.success,
                                ),
                              ),
                              Text(
                                widget.store.tr('pendingBalance'),
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  _showAmountSheet(context, c, isCredit: true),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.danger,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(widget.store.tr('addCredit')),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () =>
                                  _showAmountSheet(context, c, isCredit: false),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.success,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(widget.store.tr('recordPayment')),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: (balance <= 0 || c.optedOut)
                                  ? null
                                  : () {
                                      widget.store
                                          .createDuesReminderDraft(c.id);
                                      widget.onOpenChat();
                                    },
                              icon: const Icon(Icons.chat_rounded, size: 17),
                              label: Text(widget.store.tr('remind')),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  _showSimulateReplyDialog(context, c),
                              icon: const Icon(Icons.reply_rounded, size: 17),
                              label: Text(widget.store.tr('simulateReply')),
                            ),
                          ),
                        ],
                      ),
                      if (entries.isNotEmpty) ...[
                        const Divider(height: 18),
                        for (final e in entries.take(3))
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              children: [
                                Icon(
                                  e.type == KhataEntryType.credit
                                      ? Icons.arrow_upward_rounded
                                      : Icons.arrow_downward_rounded,
                                  size: 14,
                                  color: e.type == KhataEntryType.credit
                                      ? AppTheme.danger
                                      : AppTheme.success,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    e.note,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppTheme.textSecondary,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Text(
                                  '${e.type == KhataEntryType.credit ? '+' : '-'}${AppStrings.formatRupees(e.amountPaise)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: e.type == KhataEntryType.credit
                                        ? AppTheme.danger
                                        : AppTheme.success,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAmountSheet(
    BuildContext context,
    Customer customer, {
    required bool isCredit,
  }) {
    final amountCtrl = TextEditingController();
    final noteCtrl = TextEditingController();
    PaymentMode mode = PaymentMode.cash;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                16,
                16,
                16,
                MediaQuery.of(ctx).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${isCredit ? widget.store.tr('addCredit') : widget.store.tr('recordPayment')} — ${customer.name}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: amountCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Amount (₹)',
                      prefixText: '₹ ',
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (!isCredit) ...[
                    Row(
                      children: [
                        ChoiceChip(
                          label: const Text('Cash'),
                          selected: mode == PaymentMode.cash,
                          onSelected: (_) =>
                              setModalState(() => mode = PaymentMode.cash),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('UPI'),
                          selected: mode == PaymentMode.upi,
                          onSelected: (_) =>
                              setModalState(() => mode = PaymentMode.upi),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                  TextField(
                    controller: noteCtrl,
                    decoration: const InputDecoration(labelText: 'Note'),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final rs = double.tryParse(amountCtrl.text.trim()) ?? 0;
                        if (rs <= 0) return;
                        final paise = (rs * 100).round();
                        if (isCredit) {
                          widget.store.addKhataCredit(
                            customerId: customer.id,
                            amountPaise: paise,
                            note: noteCtrl.text.trim(),
                          );
                        } else {
                          widget.store.recordKhataPayment(
                            customerId: customer.id,
                            amountPaise: paise,
                            mode: mode,
                            note: noteCtrl.text.trim(),
                          );
                        }
                        Navigator.pop(ctx);
                      },
                      child: Text(widget.store.tr('confirmAndSave')),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showSimulateReplyDialog(BuildContext context, Customer customer) {
    final replyCtrl =
        TextEditingController(text: 'Repu morning istha anna');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('WhatsApp Reply (${customer.name})'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Simulates n8n inbound WhatsApp webhook + LLM promise extraction:',
              style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: replyCtrl,
              decoration: const InputDecoration(
                labelText: 'Customer WhatsApp message',
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [
                ActionChip(
                  label: const Text('Repu morning istha anna'),
                  onPressed: () =>
                      replyCtrl.text = 'Repu morning istha anna',
                ),
                ActionChip(
                  label: const Text('STOP'),
                  onPressed: () => replyCtrl.text = 'STOP',
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              widget.store
                  .simulateCustomerReply(customer.id, replyCtrl.text.trim());
              Navigator.pop(ctx);
            },
            child: const Text('Run n8n Parser'),
          ),
        ],
      ),
    );
  }

  void _showAddCustomerDialog(BuildContext context) {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController(text: '+91 ');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Khata Customer'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Customer Name'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'WhatsApp Phone'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty) return;
              widget.store.addCustomer(
                name: nameCtrl.text.trim(),
                phone: phoneCtrl.text.trim(),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
