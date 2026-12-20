import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';

class SupplierBillScreen extends StatefulWidget {
  const SupplierBillScreen({super.key});

  @override
  State<SupplierBillScreen> createState() => _SupplierBillScreenState();
}

class _SupplierBillScreenState extends State<SupplierBillScreen> {
  final _picker = ImagePicker();
  bool _extracted = false;
  late Map<int, int> _ocrLines; // itemId -> deltaBase

  @override
  void initState() {
    super.initState();
    _ocrLines = {
      1: 20000, // 20 kg Sugar
      4: 15000, // 15 L Sunflower Oil
    };
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      await _picker.pickImage(source: source);
    } catch (_) {}
    setState(() => _extracted = true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ShopState>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chipSupplierBill)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Camera'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickPhoto(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Demo Bill'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_extracted) ...[
              const Text('Extracted Stock-In Lines', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: _ocrLines.entries.map((e) {
                    final item = state.items.firstWhere((i) => i.id == e.key);
                    return Card(
                      child: ListTile(
                        title: Text(item.localizedName(state.langCode), style: const TextStyle(fontWeight: FontWeight.bold)),
                        trailing: Text(
                          '+${Formatters.friendlyQty(e.value, item.baseUnit)}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1B5E20)),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () async {
                  await state.applyStockIn(_ocrLines);
                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Stock refilled!')),
                    );
                  }
                },
                icon: const Icon(Icons.check),
                label: Text(l10n.confirmStockIn),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
