import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../core/utils/formatters.dart';
import '../supplier_bill/supplier_bill_screen.dart';
import 'confirmation_card.dart';
import 'mic_button.dart';
import 'undo_snackbar.dart';
import 'voice_recorder_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _textController = TextEditingController();
  final _recorder = VoiceRecorderService();
  bool _isListening = false;
  List<ParsedDraftLine> _pendingLines = [];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _parseInput(String text) {
    if (text.trim().isEmpty) return;
    final state = context.read<ShopState>();
    final parsed = state.parseSaleInput(text);
    setState(() {
      _pendingLines = parsed;
    });
  }

  Future<void> _toggleMic() async {
    final state = context.read<ShopState>();
    if (_isListening) {
      await _recorder.stop();
      setState(() => _isListening = false);
      _parseInput(_textController.text);
      return;
    }

    setState(() => _isListening = true);
    final sttLocale = switch (state.langCode) {
      'te' => 'te_IN',
      'hi' => 'hi_IN',
      _ => 'en_IN',
    };
    await _recorder.startListening(
      localeId: sttLocale,
      onResult: (words) {
        _textController.text = words;
      },
    );
  }

  Future<void> _commitPending() async {
    if (_pendingLines.isEmpty) return;
    final state = context.read<ShopState>();
    final l10n = AppLocalizations.of(context)!;
    final sale = await state.commitSale(_pendingLines);
    setState(() {
      _pendingLines = [];
      _textController.clear();
    });
    if (!mounted) return;
    showUndoSaleSnackbar(
      context,
      totalPaise: sale.totalPaise,
      onUndo: () async {
        await state.reverseSale(sale.id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.saleUndone), duration: const Duration(seconds: 2)),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ShopState>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ActionChip(
                avatar: const Icon(Icons.bolt, size: 18),
                label: Text('${l10n.chipSale}: ₹30 sugar, 450g toor dal'),
                onPressed: () {
                  _textController.text = '₹30 sugar ivvu, 450g toor dal ivvu';
                  _parseInput(_textController.text);
                },
              ),
              ActionChip(
                avatar: const Icon(Icons.receipt_long, size: 18),
                label: Text(l10n.chipSupplierBill),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SupplierBillScreen()),
                  );
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            children: [
              if (_pendingLines.isNotEmpty)
                ConfirmationCard(
                  lines: _pendingLines,
                  onConfirm: _commitPending,
                  onDiscard: () => setState(() => _pendingLines = []),
                ),
              for (final sale in state.sales.take(15))
                Card(
                  color: sale.isReversed ? Colors.grey.shade200 : null,
                  child: ListTile(
                    leading: Icon(
                      sale.isReversed ? Icons.undo : Icons.check_circle,
                      color: sale.isReversed ? Colors.grey : const Color(0xFF1B5E20),
                    ),
                    title: Text(
                      sale.lines.map((l) => '${l.itemName} (${Formatters.friendlyQty(l.qtyBase, l.baseUnit)})').join(', '),
                      style: TextStyle(
                        decoration: sale.isReversed ? TextDecoration.lineThrough : null,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Text(
                      Formatters.inr(sale.totalPaise),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        decoration: sale.isReversed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          color: Colors.white,
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.camera_alt_outlined, size: 28),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SupplierBillScreen()),
                  );
                },
              ),
              Expanded(
                child: TextField(
                  controller: _textController,
                  decoration: InputDecoration(
                    hintText: _isListening ? l10n.listening : l10n.typeSaleHint,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.send),
                      onPressed: () => _parseInput(_textController.text),
                    ),
                  ),
                  onSubmitted: _parseInput,
                ),
              ),
              const SizedBox(width: 10),
              MicButton(isListening: _isListening, onPressed: _toggleMic),
            ],
          ),
        ),
      ],
    );
  }
}
