import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/shop_models.dart';
import '../state/shop_store.dart';
import '../theme/app_theme.dart';

class StockScreen extends StatefulWidget {
  final ShopStore store;
  const StockScreen({super.key, required this.store});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.store.items.where((item) {
      if (_query.isEmpty) return true;
      final q = _query.toLowerCase();
      return item.nameFor(widget.store.language).toLowerCase().contains(q) ||
          item.aliases.any((a) => a.toLowerCase().contains(q));
    }).toList();

    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: const InputDecoration(
                    hintText: 'Search item (Sugar, Chakkera, Dal...)',
                    prefixIcon: Icon(Icons.search_rounded),
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: widget.store.tr('starterPack'),
                onPressed: widget.store.loadStarterPackIfEmpty,
                icon: const Icon(Icons.playlist_add_check_rounded),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(14),
            itemCount: filtered.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = filtered[index];
              final price = widget.store.currentPriceFor(item.id);
              final stockBase = widget.store.currentStockBase(item.id);
              final bool isLow = stockBase <= item.lowStockThresholdBase;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.nameFor(widget.store.language),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isLow
                                  ? AppTheme.dangerLight
                                  : AppTheme.successLight,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              item.baseUnit.formatQuantity(stockBase),
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: isLow
                                    ? AppTheme.danger
                                    : AppTheme.success,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Sell: ${AppStrings.formatRupees(price.sellPricePaise)}/${item.baseUnit.unitLabel}  •  Cost: ${AppStrings.formatRupees(price.costPricePaise)}/${item.baseUnit.unitLabel}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () =>
                                _showEditPriceDialog(context, item, price),
                            icon: const Icon(Icons.edit_rounded, size: 16),
                            label: Text(widget.store.tr('editPrice')),
                          ),
                          OutlinedButton.icon(
                            onPressed: () =>
                                _showPriceHistoryDialog(context, item),
                            icon: const Icon(Icons.history_rounded, size: 16),
                            label: Text(widget.store.tr('priceHistory')),
                          ),
                          IconButton(
                            tooltip: widget.store.tr('adjustStock'),
                            onPressed: () =>
                                _showAdjustStockDialog(context, item),
                            icon: const Icon(Icons.tune_rounded),
                          ),
                        ],
                      ),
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

  void _showEditPriceDialog(
    BuildContext context,
    Item item,
    ItemPrice current,
  ) {
    final sellCtrl = TextEditingController(
      text: (current.sellPricePaise % 100 == 0)
          ? (current.sellPricePaise ~/ 100).toString()
          : (current.sellPricePaise / 100).toStringAsFixed(2),
    );
    final costCtrl = TextEditingController(
      text: (current.costPricePaise % 100 == 0)
          ? (current.costPricePaise ~/ 100).toString()
          : (current.costPricePaise / 100).toStringAsFixed(2),
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${widget.store.tr('editPrice')} — ${item.nameFor(widget.store.language)}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Creates a new effective-dated price version. Past bills remain locked at old rates.',
              style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: sellCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Selling Price (₹/${item.baseUnit.unitLabel})',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: costCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Cost Price (₹/${item.baseUnit.unitLabel})',
              ),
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
              final sell = double.tryParse(sellCtrl.text.trim()) ?? 0;
              final cost = double.tryParse(costCtrl.text.trim()) ?? 0;
              if (sell <= 0) return;
              widget.store.updateItemPrice(
                itemId: item.id,
                newSellPricePaise: (sell * 100).round(),
                newCostPricePaise: (cost * 100).round(),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Rate'),
          ),
        ],
      ),
    );
  }

  void _showPriceHistoryDialog(BuildContext context, Item item) {
    final history = widget.store.priceHistoryFor(item.id);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${item.nameFor(widget.store.language)} — ${widget.store.tr('priceHistory')}'),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final p in history)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.sell_rounded, size: 18),
                  title: Text(
                    'Sell ${AppStrings.formatRupees(p.sellPricePaise)} / Cost ${AppStrings.formatRupees(p.costPricePaise)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    'From ${p.effectiveFrom.hour.toString().padLeft(2, '0')}:${p.effectiveFrom.minute.toString().padLeft(2, '0')} • ${p.changedBy}',
                  ),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAdjustStockDialog(BuildContext context, Item item) {
    final qtyCtrl = TextEditingController();
    final noteCtrl = TextEditingController(text: 'Count correction');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${widget.store.tr('adjustStock')} — ${item.nameFor(widget.store.language)}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: qtyCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(signed: true),
              decoration: InputDecoration(
                labelText: 'Delta in base units (${item.baseUnit.name}, e.g. 1000 or -500)',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: 'Reason'),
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
              final delta = int.tryParse(qtyCtrl.text.trim()) ?? 0;
              if (delta == 0) return;
              widget.store.adjustStock(
                itemId: item.id,
                deltaBase: delta,
                note: noteCtrl.text.trim(),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }
}
