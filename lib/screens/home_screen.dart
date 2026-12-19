import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/shop_models.dart';
import '../state/shop_store.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  final ShopStore store;
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.store,
    required this.onNavigateTab,
  });

  @override
  Widget build(BuildContext context) {
    final salesTotal = AppStrings.formatRupees(store.todaysTotalSalesPaise);
    final profitTotal =
        AppStrings.formatRupees(store.todaysEstimatedProfitPaise);
    final khataTotal = AppStrings.formatRupees(store.totalOutstandingKhataPaise);
    final pendingApprovals = store.pendingDrafts.length;
    final promised = store.promisedCustomers;
    final lowStock = store.lowStockItems;
    final todaysBills = store.todaysActiveSales.reversed.toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        // Top 2x2 Summary Grid (10-second 9 PM Closing Check)
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: store.tr('todaysSales'),
                value: salesTotal,
                icon: Icons.point_of_sale_rounded,
                color: AppTheme.primary,
                bgColor: AppTheme.primaryLight,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                label: store.tr('estProfit'),
                value: profitTotal,
                icon: Icons.trending_up_rounded,
                color: AppTheme.success,
                bgColor: AppTheme.successLight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => onNavigateTab(2),
                borderRadius: BorderRadius.circular(14),
                child: _StatCard(
                  label: store.tr('totalKhata'),
                  value: khataTotal,
                  icon: Icons.menu_book_rounded,
                  color: AppTheme.accent,
                  bgColor: AppTheme.accentLight,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InkWell(
                onTap: () => onNavigateTab(1),
                borderRadius: BorderRadius.circular(14),
                child: _StatCard(
                  label: store.tr('pendingApprovals'),
                  value: '$pendingApprovals',
                  icon: Icons.mark_chat_unread_rounded,
                  color: pendingApprovals > 0
                      ? AppTheme.danger
                      : AppTheme.textSecondary,
                  bgColor: pendingApprovals > 0
                      ? AppTheme.dangerLight
                      : const Color(0xFFE2E8F0),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        // Promised to Pay section
        _SectionHeader(
          title: store.tr('promisedList'),
          icon: Icons.event_available_rounded,
          color: AppTheme.primary,
        ),
        const SizedBox(height: 8),
        if (promised.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                store.tr('noPromises'),
                style: const TextStyle(color: AppTheme.textSecondary),
              ),
            ),
          )
        else
          Card(
            child: Column(
              children: [
                for (int i = 0; i < promised.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    onTap: () => onNavigateTab(2),
                    leading: CircleAvatar(
                      backgroundColor: AppTheme.primaryLight,
                      child: Text(
                        promised[i].name[0],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryDark,
                        ),
                      ),
                    ),
                    title: Text(
                      promised[i].name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      AppStrings.formatRupees(
                        store.customerBalancePaise(promised[i].id),
                      ),
                      style: const TextStyle(
                        color: AppTheme.danger,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.successLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        promised[i].promisedLabel ?? '',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.success,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

        const SizedBox(height: 18),

        // Low-Stock Alerts with 1-tap Draft Restock
        _SectionHeader(
          title: store.tr('lowStockAlerts'),
          icon: Icons.warning_amber_rounded,
          color: AppTheme.warning,
        ),
        const SizedBox(height: 8),
        if (lowStock.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                store.tr('allStockHealthy'),
                style: const TextStyle(color: AppTheme.success),
              ),
            ),
          )
        else
          Card(
            child: Column(
              children: [
                for (int i = 0; i < lowStock.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lowStock[i].nameFor(store.language),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Left: ${lowStock[i].baseUnit.formatQuantity(store.currentStockBase(lowStock[i].id))}',
                                style: const TextStyle(
                                  color: AppTheme.danger,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            store.createRestockDraft(lowStock[i]);
                            onNavigateTab(1);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.accent,
                            minimumSize: const Size(48, 40),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                          ),
                          icon: const Icon(Icons.send_rounded, size: 16),
                          label: Text(
                            store.tr('draftRestock'),
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

        const SizedBox(height: 18),

        // Today's Bills (demonstrates Snapshot Price Locking)
        _SectionHeader(
          title: store.tr('todaysBills'),
          icon: Icons.receipt_long_rounded,
          color: AppTheme.textPrimary,
        ),
        const SizedBox(height: 8),
        if (todaysBills.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Text('No sales recorded yet today.'),
            ),
          )
        else
          Card(
            child: Column(
              children: [
                for (int i = 0; i < todaysBills.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _BillTile(sale: todaysBills[i]),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color bgColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const Spacer(),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppTheme.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: color),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _BillTile extends StatelessWidget {
  final Sale sale;
  const _BillTile({required this.sale});

  @override
  Widget build(BuildContext context) {
    final hh = sale.createdAt.hour.toString().padLeft(2, '0');
    final mm = sale.createdAt.minute.toString().padLeft(2, '0');
    final summary = sale.lines
        .map(
          (l) =>
              '${l.baseUnit.formatQuantity(l.qtyBase)} ${l.itemNameSnapshot} @ ${AppStrings.formatRupees(l.unitPriceSnapshotPaise)}/${l.baseUnit.unitLabel}',
        )
        .join(', ');

    return ListTile(
      dense: true,
      title: Row(
        children: [
          Text(
            '$hh:$mm',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryDark,
            ),
          ),
          if (sale.customerName != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppTheme.accentLight,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                sale.customerName!,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.warning,
                ),
              ),
            ),
          ],
          const Spacer(),
          Text(
            AppStrings.formatRupees(sale.totalPaise),
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
        ],
      ),
      subtitle: Text(
        summary,
        style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
      ),
    );
  }
}
