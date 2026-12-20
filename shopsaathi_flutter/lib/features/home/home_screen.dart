import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import '../reminders/reminder_draft_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ShopState>();
    final lowStock = state.lowStockItems;
    final promised = state.promisedCustomers;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: _KpiCard(
                  title: l10n.todaysSales,
                  value: Formatters.inr(state.todaySalesPaise),
                  icon: Icons.point_of_sale,
                  color: const Color(0xFF1B5E20),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KpiCard(
                  title: l10n.estimatedProfit,
                  value: Formatters.inr(state.estimatedProfitPaise),
                  icon: Icons.trending_up,
                  color: const Color(0xFF00695C),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book, color: Color(0xFFE65100), size: 30),
              title: Text(l10n.totalOutstandingKhata),
              trailing: Text(
                Formatters.inr(state.totalOutstandingKhataPaise),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.event_available, color: Colors.blue),
                      const SizedBox(width: 8),
                      Text(l10n.promisedTomorrow, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const Spacer(),
                      CircleAvatar(radius: 12, child: Text('${promised.length}', style: const TextStyle(fontSize: 12))),
                    ],
                  ),
                  if (promised.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: promised
                          .map((c) => Chip(
                                label: Text('${c.name} (${Formatters.inr(c.pendingBalancePaise)})'),
                                avatar: const Icon(Icons.person, size: 16),
                              ))
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: lowStock.isEmpty ? null : Colors.red.shade50,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: lowStock.isEmpty ? Colors.green : Colors.red.shade800),
                      const SizedBox(width: 8),
                      Text(l10n.lowStockAlerts, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const Spacer(),
                      Text('${lowStock.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  if (lowStock.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      lowStock.take(3).map((i) => '${i.localizedName(state.langCode)} (${Formatters.friendlyQty(i.stockBase, i.baseUnit)})').join(' • '),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        final itemNames = lowStock.map((i) => i.localizedName(state.langCode)).join(', ');
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => ReminderDraftSheet(
                            recipientName: 'Wholesale Supplier',
                            initialDraft: 'Namaste anna, please send stock for: $itemNames. - Sri Lakshmi Kirana Store',
                          ),
                        );
                      },
                      icon: const Icon(Icons.send_to_mobile),
                      label: Text(l10n.draftRestockMessage),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 13, color: Colors.black54)),
            const SizedBox(height: 4),
            Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}
