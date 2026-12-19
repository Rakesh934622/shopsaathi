import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../models/shop_models.dart';
import '../state/shop_store.dart';
import '../theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  final ShopStore store;
  const ChatScreen({super.key, required this.store});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isListening = false;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendText({bool isVoice = false}) {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    widget.store.submitVoiceOrTextSale(text, isVoice: isVoice);
    _scrollToBottom();
  }

  void _toggleMic() {
    if (_isListening) {
      setState(() => _isListening = false);
      if (_controller.text.trim().isNotEmpty) {
        _sendText(isVoice: true);
      }
      return;
    }

    setState(() => _isListening = true);
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => _VoiceSimulatorSheet(
        store: widget.store,
        onPickedPhrase: (phrase) {
          Navigator.pop(ctx);
          setState(() => _isListening = false);
          widget.store.submitVoiceOrTextSale(phrase, isVoice: true);
          _scrollToBottom();
        },
      ),
    ).whenComplete(() {
      if (mounted) setState(() => _isListening = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = widget.store.chatMessages;

    return Column(
      children: [
        // Quick action chips (Sale presets + Supplier Bill Stock In)
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ActionChip(
                  avatar: const Icon(Icons.camera_alt_rounded,
                      size: 18, color: AppTheme.accent),
                  label: Text(widget.store.tr('supplierBillChip')),
                  backgroundColor: AppTheme.accentLight,
                  side: BorderSide.none,
                  onPressed: () {
                    widget.store.triggerSupplierBillOcr();
                    _scrollToBottom();
                  },
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.mic_rounded,
                      size: 18, color: AppTheme.primary),
                  label: const Text('₹30 sugar ivvu, 450g toor dal'),
                  backgroundColor: AppTheme.primaryLight,
                  side: BorderSide.none,
                  onPressed: () {
                    widget.store.submitVoiceOrTextSale(
                      '₹30 sugar ivvu, 450g toor dal ivvu',
                      isVoice: true,
                    );
                    _scrollToBottom();
                  },
                ),
                const SizedBox(width: 8),
                ActionChip(
                  avatar: const Icon(Icons.person_rounded,
                      size: 18, color: AppTheme.primaryDark),
                  label: const Text('2kg sugar, 1L oil, Ramesh paid ₹150'),
                  backgroundColor: const Color(0xFFE2E8F0),
                  side: BorderSide.none,
                  onPressed: () {
                    widget.store.submitVoiceOrTextSale(
                      '2kg sugar, 1L oil, Ramesh paid ₹150',
                      isVoice: true,
                    );
                    _scrollToBottom();
                  },
                ),
              ],
            ),
          ),
        ),
        const Divider(height: 1),

        // Telegram-style chat stream
        Expanded(
          child: Container(
            color: AppTheme.chatBg,
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                return _ChatBubble(
                  store: widget.store,
                  message: msg,
                );
              },
            ),
          ),
        ),

        // Bottom Voice + Photo + Text Composer
        SafeArea(
          top: false,
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            child: Row(
              children: [
                IconButton(
                  tooltip: widget.store.tr('supplierBillChip'),
                  onPressed: () {
                    widget.store.triggerSupplierBillOcr();
                    _scrollToBottom();
                  },
                  icon: const Icon(Icons.add_a_photo_rounded,
                      color: AppTheme.primary),
                ),
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendText(),
                    decoration: InputDecoration(
                      hintText: _isListening
                          ? widget.store.tr('listening')
                          : widget.store.tr('micHint'),
                      hintStyle: const TextStyle(fontSize: 13),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _controller,
                  builder: (context, val, _) {
                    if (val.text.trim().isNotEmpty) {
                      return SizedBox(
                        width: 48,
                        height: 48,
                        child: FloatingActionButton(
                          heroTag: 'send_btn',
                          elevation: 0,
                          backgroundColor: AppTheme.primary,
                          onPressed: () => _sendText(),
                          child: const Icon(Icons.send_rounded,
                              color: Colors.white),
                        ),
                      );
                    }
                    return SizedBox(
                      width: 48,
                      height: 48,
                      child: FloatingActionButton(
                        heroTag: 'mic_btn',
                        elevation: 0,
                        backgroundColor:
                            _isListening ? AppTheme.danger : AppTheme.primary,
                        onPressed: _toggleMic,
                        child: Icon(
                          _isListening ? Icons.stop_rounded : Icons.mic_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ShopStore store;
  final ChatMessage message;

  const _ChatBubble({required this.store, required this.message});

  @override
  Widget build(BuildContext context) {
    final align =
        message.isFromUser ? Alignment.centerRight : Alignment.centerLeft;

    if (message.kind == ChatMessageKind.saleConfirmation &&
        message.saleDraftLines != null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: _SaleConfirmationCard(store: store, message: message),
      );
    }

    if (message.kind == ChatMessageKind.billConfirmation &&
        message.billLines != null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: _BillConfirmationCard(store: store, message: message),
      );
    }

    if (message.kind == ChatMessageKind.draftApproval &&
        message.draftId != null) {
      return Align(
        alignment: Alignment.centerLeft,
        child: _DraftApprovalCard(store: store, draftId: message.draftId!),
      );
    }

    return Align(
      alignment: align,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.82,
        ),
        decoration: BoxDecoration(
          color: message.isFromUser
              ? AppTheme.outgoingBubble
              : AppTheme.incomingBubble,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (message.kind == ChatMessageKind.userVoice) ...[
              const Icon(Icons.mic_rounded, size: 16, color: AppTheme.primary),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                message.text,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SaleConfirmationCard extends StatelessWidget {
  final ShopStore store;
  final ChatMessage message;

  const _SaleConfirmationCard({required this.store, required this.message});

  @override
  Widget build(BuildContext context) {
    final lines = message.saleDraftLines!;
    final totalPaise = lines.fold<int>(0, (s, l) => s + l.lineTotalPaise);
    final bool hasUnmatched = lines.any((l) => l.itemId == null);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      constraints: const BoxConstraints(maxWidth: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: message.confirmed ? AppTheme.success : AppTheme.primary,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                message.confirmed
                    ? Icons.check_circle_rounded
                    : Icons.receipt_rounded,
                color: message.confirmed ? AppTheme.success : AppTheme.primary,
                size: 20,
              ),
              const SizedBox(width: 6),
              Text(
                message.confirmed ? 'Saved & Stock Updated' : 'Confirm Sale',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color:
                      message.confirmed ? AppTheme.success : AppTheme.primaryDark,
                ),
              ),
              const Spacer(),
              Text(
                AppStrings.formatRupees(totalPaise),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          if (message.customerName != null) ...[
            const SizedBox(height: 6),
            Builder(
              builder: (context) {
                final paid = message.paidPaise ?? 0;
                final due = (totalPaise - paid).clamp(0, totalPaise);
                return Text(
                  'Customer: ${message.customerName}'
                  ' • Paid: ${AppStrings.formatRupees(paid)}'
                  ' • Due: ${AppStrings.formatRupees(due)}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.accent,
                  ),
                );
              },
            ),
          ],
          const Divider(height: 16),
          for (int i = 0; i < lines.length; i++) ...[
            if (lines[i].itemId == null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Unknown item "${lines[i].rawText}" — pick match:',
                    style: const TextStyle(
                      color: AppTheme.danger,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: lines[i].suggestionItemIds.map((sugId) {
                      final item = store.items.firstWhere((e) => e.id == sugId);
                      return ActionChip(
                        label: Text(item.nameFor(store.language)),
                        onPressed: message.confirmed
                            ? null
                            : () => store.resolveUnmatchedLine(
                                  messageId: message.id,
                                  lineIndex: i,
                                  chosenItemId: sugId,
                                ),
                      );
                    }).toList(),
                  ),
                ],
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lines[i].itemName,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            '${lines[i].baseUnit.formatQuantity(lines[i].qtyBase)} × ${AppStrings.formatRupees(lines[i].unitPricePaise)}/${lines[i].baseUnit.unitLabel}'
                            '${lines[i].isReverseRupee ? ' (reverse-₹)' : ''}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      AppStrings.formatRupees(lines[i].lineTotalPaise),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
          ],
          if (!message.confirmed) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: hasUnmatched
                    ? null
                    : () => store.confirmSaleCard(message.id),
                icon: const Icon(Icons.check_rounded),
                label: Text(store.tr('confirmAndSave')),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BillConfirmationCard extends StatelessWidget {
  final ShopStore store;
  final ChatMessage message;

  const _BillConfirmationCard({required this.store, required this.message});

  @override
  Widget build(BuildContext context) {
    final lines = message.billLines!;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      constraints: const BoxConstraints(maxWidth: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: message.confirmed ? AppTheme.success : AppTheme.accent,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                message.confirmed
                    ? Icons.inventory_rounded
                    : Icons.document_scanner_rounded,
                color: message.confirmed ? AppTheme.success : AppTheme.accent,
              ),
              const SizedBox(width: 8),
              Text(
                message.confirmed
                    ? 'Stock Refilled via OCR'
                    : 'Supplier Bill OCR (Stock In)',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const Divider(height: 14),
          for (final l in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l.itemName,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    '+${l.baseUnit.formatQuantity(l.qtyBase)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.success,
                    ),
                  ),
                ],
              ),
            ),
          if (!message.confirmed) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                ),
                onPressed: () => store.confirmSupplierBillCard(message.id),
                icon: const Icon(Icons.add_box_rounded),
                label: Text(store.tr('confirmAndSave')),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DraftApprovalCard extends StatelessWidget {
  final ShopStore store;
  final String draftId;

  const _DraftApprovalCard({required this.store, required this.draftId});

  @override
  Widget build(BuildContext context) {
    final draft = store.drafts.firstWhere(
      (d) => d.id == draftId,
      orElse: () => MessageDraft(
        id: draftId,
        targetId: '',
        targetName: '',
        targetPhone: '',
        kind: DraftKind.duesReminder,
        text: '',
        language: AppLanguage.en,
        status: DraftStatus.discarded,
        createdAt: DateTime.now(),
      ),
    );

    final bool isPending = draft.status == DraftStatus.draft;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      constraints: const BoxConstraints(maxWidth: 500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: draft.status == DraftStatus.sent
              ? AppTheme.success
              : AppTheme.accent,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.chat_rounded, color: AppTheme.primary, size: 18),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'WhatsApp Draft → ${draft.targetName}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: draft.status == DraftStatus.sent
                      ? AppTheme.successLight
                      : AppTheme.accentLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  draft.status.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: draft.status == DraftStatus.sent
                        ? AppTheme.success
                        : AppTheme.warning,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.background,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              draft.text,
              style: const TextStyle(fontSize: 13.5),
            ),
          ),
          if (isPending) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => store.approveAndSendDraft(draft.id),
                    icon: const Icon(Icons.send_rounded, size: 17),
                    label: Text(store.tr('approveAndSend')),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () => store.discardDraft(draft.id),
                  child: Text(store.tr('discard')),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _VoiceSimulatorSheet extends StatelessWidget {
  final ShopStore store;
  final ValueChanged<String> onPickedPhrase;

  const _VoiceSimulatorSheet({
    required this.store,
    required this.onPickedPhrase,
  });

  @override
  Widget build(BuildContext context) {
    final samples = [
      '₹30 sugar ivvu, 450g toor dal ivvu',
      '2kg sugar, 1L oil, Ramesh paid ₹150',
      'aadha kilo bellam, pav kg jeera',
      '1 dozen eggs, 500ml milk, Suresh ki khata lo',
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: AppTheme.dangerLight,
                child: Icon(Icons.mic_rounded, color: AppTheme.danger),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  store.tr('listening'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Tap a voice utterance to test Telugu / Hindi / English parsing:',
            style: TextStyle(fontSize: 13, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 10),
          for (final s in samples)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => onPickedPhrase(s),
                  icon: const Icon(Icons.graphic_eq_rounded, size: 18),
                  label: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(s),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
