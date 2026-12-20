import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import 'price_edit_sheet.dart';

class StockListScreen extends StatelessWidget {
  const StockListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: state.items.length,
      itemBuilder: (context, index) {
        final item = state.items[index];
        final isLow = item.stockBase <= item.lowStockThresholdBase;

        return Card(
          color: isLow ? Colors.red.shade50 : null,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            title: Text(
              item.localizedName(state.langCode),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              '${Formatters.inr(item.sellPricePerUnitPaise)} / ${Formatters.unitLabel(item.baseUnit)}',
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Formatters.friendlyQty(item.stockBase, item.baseUnit),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isLow ? Colors.red.shade800 : const Color(0xFF1B5E20),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => PriceEditSheet(item: item),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
