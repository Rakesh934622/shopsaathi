import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import '../../offline/local_db.dart';

class PriceEditSheet extends StatefulWidget {
  final LocalItem item;

  const PriceEditSheet({super.key, required this.item});

  @override
  State<PriceEditSheet> createState() => _PriceEditSheetState();
}

class _PriceEditSheetState extends State<PriceEditSheet> {
  late final TextEditingController _sellCtrl;
  late final TextEditingController _costCtrl;

  @override
  void initState() {
    super.initState();
    _sellCtrl = TextEditingController(text: (widget.item.sellPricePerUnitPaise / 100).toStringAsFixed(0));
    _costCtrl = TextEditingController(text: (widget.item.costPricePerUnitPaise / 100).toStringAsFixed(0));
  }

  @override
  void dispose() {
    _sellCtrl.dispose();
    _costCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.read<ShopState>();

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${widget.item.localizedName(state.langCode)} (per ${Formatters.unitLabel(widget.item.baseUnit)})',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _sellCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.sellingPricePerUnit, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _costCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: l10n.costPricePerUnit, border: const OutlineInputBorder()),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              final sellRs = double.tryParse(_sellCtrl.text) ?? 0;
              final costRs = double.tryParse(_costCtrl.text) ?? 0;
              await state.updateItemPrice(
                widget.item.id,
                (sellRs * 100).round(),
                (costRs * 100).round(),
              );
              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }
}
