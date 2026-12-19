import 'dart:async';
import 'package:flutter/material.dart';

import '../data/starter_pack.dart';
import '../l10n/app_strings.dart';
import '../models/shop_models.dart';
import '../services/n8n_service.dart';
import '../services/nlp_parser.dart';

class UndoBannerEvent {
  final String saleId;
  final String message;
  final DateTime expiresAt;

  const UndoBannerEvent({
    required this.saleId,
    required this.message,
    required this.expiresAt,
  });
}

class ShopStore extends ChangeNotifier {
  AppLanguage _language = AppLanguage.en;
  bool _isOffline = false;
  bool _isSyncing = false;
  bool _autoConfirmHighConfidence = false;
  String _n8nWebhookUrl = N8nService.webhookUrl;
  String _serverpodUrl = 'https://api.shopsaathi.in/serverpod';
  bool _isCallingN8n = false;
  String? _lastN8nMessage;

  final List<Item> _items = [];
  final List<ItemPrice> _prices = [];
  final List<StockMovement> _stockMovements = [];
  final List<Sale> _sales = [];
  final List<Customer> _customers = [];
  final List<KhataEntry> _khataEntries = [];
  final List<MessageDraft> _drafts = [];
  final List<ChatMessage> _chatMessages = [];
  final List<SyncOp> _syncQueue = [];

  UndoBannerEvent? _activeUndo;
  Timer? _undoTimer;
  int _idCounter = 100;

  ShopStore() {
    loadDemoData();
  }

  String _nextId(String prefix) {
    _idCounter++;
    return '${prefix}_$_idCounter';
  }

  // Getters
  AppLanguage get language => _language;
  bool get isOffline => _isOffline;
  bool get isSyncing => _isSyncing;
  bool get autoConfirmHighConfidence => _autoConfirmHighConfidence;
  String get n8nWebhookUrl => _n8nWebhookUrl;
  String get serverpodUrl => _serverpodUrl;
  bool get isCallingN8n => _isCallingN8n;
  String? get lastN8nMessage => _lastN8nMessage;
  UndoBannerEvent? get activeUndo => _activeUndo;

  List<Item> get items => _items.where((i) => !i.archived).toList();
  List<Sale> get sales => List.unmodifiable(_sales.reversed);
  List<Customer> get customers => List.unmodifiable(_customers);
  List<MessageDraft> get drafts => List.unmodifiable(_drafts.reversed);
  List<MessageDraft> get pendingDrafts =>
      _drafts.where((d) => d.status == DraftStatus.draft).toList();
  List<ChatMessage> get chatMessages => List.unmodifiable(_chatMessages);
  List<SyncOp> get syncQueue => List.unmodifiable(_syncQueue.reversed);
  int get pendingSyncCount => _syncQueue.where((op) => !op.synced).length;

  String tr(String key) => AppStrings.get(_language, key);

  void setLanguage(AppLanguage lang) {
    _language = lang;
    notifyListeners();
  }

  void setAutoConfirm(bool value) {
    _autoConfirmHighConfidence = value;
    notifyListeners();
  }

  void updateEndpoints({String? n8n, String? serverpod}) {
    if (n8n != null && n8n.trim().isNotEmpty) {
      _n8nWebhookUrl = n8n.trim();
      N8nService.webhookUrl = _n8nWebhookUrl;
    }
    if (serverpod != null && serverpod.trim().isNotEmpty) {
      _serverpodUrl = serverpod.trim();
    }
    notifyListeners();
  }

  void toggleOffline(bool offline) {
    _isOffline = offline;
    notifyListeners();
    if (!offline && pendingSyncCount > 0) {
      syncAllPending();
    }
  }

  Future<void> syncAllPending() async {
    if (_isOffline || pendingSyncCount == 0 || _isSyncing) return;
    _isSyncing = true;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    for (int i = 0; i < _syncQueue.length; i++) {
      if (!_syncQueue[i].synced) {
        _syncQueue[i] = _syncQueue[i].copyWith(synced: true);
      }
    }
    _isSyncing = false;
    notifyListeners();
  }

  void _enqueueSyncOp(String type, String summary) {
    _syncQueue.add(
      SyncOp(
        clientOpId: 'op_${DateTime.now().millisecondsSinceEpoch}_$_idCounter',
        type: type,
        summary: summary,
        createdAt: DateTime.now(),
        synced: !_isOffline,
      ),
    );
  }

  // Price & Stock computations
  ItemPrice currentPriceFor(String itemId) {
    final matching = _prices.where((p) => p.itemId == itemId).toList()
      ..sort((a, b) => b.effectiveFrom.compareTo(a.effectiveFrom));
    if (matching.isNotEmpty) return matching.first;
    return ItemPrice(
      id: 'fallback',
      itemId: itemId,
      sellPricePaise: 5000,
      costPricePaise: 4000,
      effectiveFrom: DateTime.now(),
    );
  }

  List<ItemPrice> priceHistoryFor(String itemId) {
    return _prices.where((p) => p.itemId == itemId).toList()
      ..sort((a, b) => b.effectiveFrom.compareTo(a.effectiveFrom));
  }

  int currentStockBase(String itemId) {
    return _stockMovements
        .where((m) => m.itemId == itemId)
        .fold<int>(0, (sum, m) => sum + m.deltaBase);
  }

  List<Item> get lowStockItems {
    return items
        .where((item) => currentStockBase(item.id) <= item.lowStockThresholdBase)
        .toList();
  }

  // Today's metrics
  List<Sale> get todaysActiveSales {
    final now = DateTime.now();
    return _sales.where((s) {
      return !s.isReversed &&
          s.createdAt.year == now.year &&
          s.createdAt.month == now.month &&
          s.createdAt.day == now.day;
    }).toList();
  }

  int get todaysTotalSalesPaise =>
      todaysActiveSales.fold<int>(0, (sum, s) => sum + s.totalPaise);

  int get todaysEstimatedProfitPaise =>
      todaysActiveSales.fold<int>(0, (sum, s) => sum + s.totalProfitPaise);

  // Khata computations (append-only)
  int customerBalancePaise(String customerId) {
    int balance = 0;
    for (final entry in _khataEntries.where((e) => e.customerId == customerId)) {
      switch (entry.type) {
        case KhataEntryType.credit:
          balance += entry.amountPaise;
          break;
        case KhataEntryType.payment:
        case KhataEntryType.reversal:
          balance -= entry.amountPaise;
          break;
      }
    }
    return balance;
  }

  int get totalOutstandingKhataPaise {
    return _customers.fold<int>(
      0,
      (sum, c) => sum + customerBalancePaise(c.id).clamp(0, 1 << 30),
    );
  }

  List<KhataEntry> entriesForCustomer(String customerId) {
    return _khataEntries
        .where((e) => e.customerId == customerId)
        .toList()
        .reversed
        .toList();
  }

  List<Customer> get promisedCustomers =>
      _customers.where((c) => c.promisedLabel != null).toList();

  // Mutations
  void updateItemPrice({
    required String itemId,
    required int newSellPricePaise,
    required int newCostPricePaise,
  }) {
    _prices.add(
      ItemPrice(
        id: _nextId('price'),
        itemId: itemId,
        sellPricePaise: newSellPricePaise,
        costPricePaise: newCostPricePaise,
        effectiveFrom: DateTime.now(),
      ),
    );
    _enqueueSyncOp('PRICE_UPDATE', 'Updated price for $itemId');
    notifyListeners();
  }

  void adjustStock({
    required String itemId,
    required int deltaBase,
    required String note,
  }) {
    _stockMovements.add(
      StockMovement(
        id: _nextId('mov'),
        itemId: itemId,
        deltaBase: deltaBase,
        reason: StockMovementReason.adjust,
        refId: 'manual',
        createdAt: DateTime.now(),
        note: note,
      ),
    );
    _enqueueSyncOp('STOCK_ADJUST', '$itemId ($deltaBase)');
    notifyListeners();
  }

  void loadStarterPackIfEmpty() {
    for (final def in StarterPackData.items) {
      final exists = _items.any((i) => i.id == def.item.id);
      if (!exists) {
        _items.add(def.item);
        _prices.add(
          ItemPrice(
            id: _nextId('price'),
            itemId: def.item.id,
            sellPricePaise: def.sellPricePaise,
            costPricePaise: def.costPricePaise,
            effectiveFrom: DateTime.now(),
          ),
        );
        _stockMovements.add(
          StockMovement(
            id: _nextId('mov'),
            itemId: def.item.id,
            deltaBase: def.initialStockBase,
            reason: StockMovementReason.stockIn,
            refId: 'starter_pack',
            createdAt: DateTime.now(),
          ),
        );
      }
    }
    notifyListeners();
  }

  // Chat & Voice Sale flows
  void submitVoiceOrTextSale(String text, {bool isVoice = false}) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: true,
        kind: isVoice ? ChatMessageKind.userVoice : ChatMessageKind.userText,
        text: trimmed,
        timestamp: DateTime.now(),
      ),
    );

    final parsed = NlpParser.parseSaleInput(
      input: trimmed,
      items: items,
      customers: _customers,
      currentLang: _language,
      currentPriceLookup: currentPriceFor,
    );

    if (parsed.lines.isEmpty) {
      _chatMessages.add(
        ChatMessage(
          id: _nextId('msg'),
          isFromUser: false,
          kind: ChatMessageKind.systemInfo,
          text:
              'Could not find items in "$trimmed". Try: "₹30 sugar ivvu, 450g toor dal"',
          timestamp: DateTime.now(),
        ),
      );
      notifyListeners();
      return;
    }

    final bool allMatchedHighConf = parsed.lines.every(
      (l) => l.itemId != null && l.confidence >= 0.95,
    );

    if (_autoConfirmHighConfidence && allMatchedHighConf) {
      final msg = ChatMessage(
        id: _nextId('msg'),
        isFromUser: false,
        kind: ChatMessageKind.saleConfirmation,
        text: 'Auto-confirmed sale',
        timestamp: DateTime.now(),
        saleDraftLines: parsed.lines,
        customerId: parsed.customerId,
        customerName: parsed.customerName,
        paidPaise: parsed.paidPaise,
        confirmed: true,
      );
      _chatMessages.add(msg);
      _commitSaleFromLines(
        lines: parsed.lines,
        source: isVoice ? SaleSource.voice : SaleSource.chat,
        customerId: parsed.customerId,
        customerName: parsed.customerName,
        paidPaise: parsed.paidPaise,
      );
    } else {
      _chatMessages.add(
        ChatMessage(
          id: _nextId('msg'),
          isFromUser: false,
          kind: ChatMessageKind.saleConfirmation,
          text: 'Parsed sale — tap Confirm & Save',
          timestamp: DateTime.now(),
          saleDraftLines: parsed.lines,
          customerId: parsed.customerId,
          customerName: parsed.customerName,
          paidPaise: parsed.paidPaise,
        ),
      );
      notifyListeners();
    }

    // Fire live n8n automation in the background when online
    if (!_isOffline) {
      unawaited(_syncChatOrderToN8n(trimmed));
    }
  }

  Future<void> _syncChatOrderToN8n(String messageText) async {
    _isCallingN8n = true;
    notifyListeners();

    final result = await N8nService.sendAction(
      action: 'chat_order',
      payload: {
        'message': messageText,
        'language': _language.code,
      },
    );

    _isCallingN8n = false;
    if (result['status'] == 'error') {
      _lastN8nMessage = (result['message'] ?? 'Temporary n8n issue').toString();
      _chatMessages.add(
        ChatMessage(
          id: _nextId('msg'),
          isFromUser: false,
          kind: ChatMessageKind.systemInfo,
          text: '$_lastN8nMessage (saved locally)',
          timestamp: DateTime.now(),
        ),
      );
    } else if (result['needs_restock_approval'] == true) {
      final draftText = (result['draft_restock'] ??
              'Restock needed for low-stock item. Approve to send supplier order.')
          .toString();
      final draft = MessageDraft(
        id: _nextId('draft'),
        targetId: 'n8n_restock',
        targetName: 'Primary Distributor',
        targetPhone: '+91 90000 88776',
        kind: DraftKind.restockOrder,
        text: draftText,
        language: _language,
        status: DraftStatus.draft,
        createdAt: DateTime.now(),
      );
      _drafts.add(draft);
      _chatMessages.add(
        ChatMessage(
          id: _nextId('msg'),
          isFromUser: false,
          kind: ChatMessageKind.draftApproval,
          text: draftText,
          timestamp: DateTime.now(),
          draftId: draft.id,
        ),
      );
      _lastN8nMessage = 'Synced with n8n — restock draft ready for approval';
    } else {
      _lastN8nMessage = 'Synced with n8n Cloud';
    }
    notifyListeners();
  }

  void resolveUnmatchedLine({
    required String messageId,
    required int lineIndex,
    required String chosenItemId,
  }) {
    final idx = _chatMessages.indexWhere((m) => m.id == messageId);
    if (idx == -1) return;
    final msg = _chatMessages[idx];
    final lines = msg.saleDraftLines;
    if (lines == null || lineIndex >= lines.length) return;

    final item = _items.firstWhere((i) => i.id == chosenItemId);
    final price = currentPriceFor(chosenItemId);
    final line = lines[lineIndex];
    line.itemId = item.id;
    line.itemName = item.nameFor(_language);
    line.baseUnit = item.baseUnit;
    line.unitPricePaise = price.sellPricePaise;
    line.lineTotalPaise =
        ((line.qtyBase * price.sellPricePaise) / item.baseUnit.rateBaseDivisor)
            .round();
    line.confidence = 1.0;

    notifyListeners();
  }

  void confirmSaleCard(String messageId) {
    final idx = _chatMessages.indexWhere((m) => m.id == messageId);
    if (idx == -1) return;
    final msg = _chatMessages[idx];
    if (msg.confirmed || msg.saleDraftLines == null) return;

    final validLines =
        msg.saleDraftLines!.where((l) => l.itemId != null).toList();
    if (validLines.isEmpty) return;

    _chatMessages[idx] = msg.copyWith(confirmed: true);
    _commitSaleFromLines(
      lines: validLines,
      source: SaleSource.voice,
      customerId: msg.customerId,
      customerName: msg.customerName,
      paidPaise: msg.paidPaise,
    );
  }

  void _commitSaleFromLines({
    required List<ParsedSaleLineDraft> lines,
    required SaleSource source,
    String? customerId,
    String? customerName,
    int? paidPaise,
  }) {
    final saleId = _nextId('sale');
    final now = DateTime.now();

    final saleLines = <SaleLine>[];
    for (final d in lines) {
      final item = _items.firstWhere((i) => i.id == d.itemId);
      final price = currentPriceFor(item.id);
      // Lock the exact unit price that was shown on the confirmation card
      // (so lineTotal == qty * unitPriceSnapshot always holds true).
      final int unitSell = d.unitPricePaise;
      final int unitCost = price.costPricePaise;
      final int divisor = item.baseUnit.rateBaseDivisor;

      final int lineTotal = d.isReverseRupee
          ? d.lineTotalPaise
          : ((d.qtyBase * unitSell) / divisor).round();
      final int costTotal = ((d.qtyBase * unitCost) / divisor).round();
      final int profit = lineTotal - costTotal;

      saleLines.add(
        SaleLine(
          id: _nextId('sl'),
          itemId: item.id,
          itemNameSnapshot: item.nameFor(_language),
          baseUnit: item.baseUnit,
          qtyBase: d.qtyBase,
          unitPriceSnapshotPaise: unitSell,
          costPriceSnapshotPaise: unitCost,
          lineTotalPaise: lineTotal,
          lineProfitPaise: profit,
        ),
      );

      _stockMovements.add(
        StockMovement(
          id: _nextId('mov'),
          itemId: item.id,
          deltaBase: -d.qtyBase,
          reason: StockMovementReason.sale,
          refId: saleId,
          createdAt: now,
        ),
      );
    }

    final int total = saleLines.fold<int>(0, (s, l) => s + l.lineTotalPaise);
    final int actualPaid =
        paidPaise != null ? paidPaise.clamp(0, total) : (customerId != null ? 0 : total);
    final int due = total - actualPaid;

    final sale = Sale(
      id: saleId,
      createdAt: now,
      source: source,
      customerId: customerId,
      customerName: customerName,
      paymentMode: due > 0 ? PaymentMode.credit : PaymentMode.cash,
      paidPaise: actualPaid,
      duePaise: due,
      lines: saleLines,
    );

    _sales.add(sale);

    if (customerId != null && due > 0) {
      _khataEntries.add(
        KhataEntry(
          id: _nextId('khata'),
          customerId: customerId,
          type: KhataEntryType.credit,
          amountPaise: due,
          refSaleId: saleId,
          createdAt: now,
          note: 'Sale (${saleLines.map((l) => l.itemNameSnapshot).join(', ')})',
        ),
      );
    }

    _enqueueSyncOp(
      'SALE_COMMIT',
      '${AppStrings.formatRupees(total)} (${saleLines.length} items)',
    );

    _triggerUndoBanner(saleId, tr('saleSavedUndo'));
    notifyListeners();
  }

  void _triggerUndoBanner(String saleId, String message) {
    _undoTimer?.cancel();
    _activeUndo = UndoBannerEvent(
      saleId: saleId,
      message: message,
      expiresAt: DateTime.now().add(const Duration(seconds: 5)),
    );
    _undoTimer = Timer(const Duration(seconds: 5), () {
      _activeUndo = null;
      notifyListeners();
    });
  }

  void dismissUndoBanner() {
    _undoTimer?.cancel();
    _activeUndo = null;
    notifyListeners();
  }

  void undoSale(String saleId) {
    final idx = _sales.indexWhere((s) => s.id == saleId);
    if (idx == -1) return;
    final orig = _sales[idx];
    if (orig.isReversed) return;

    final revId = _nextId('rev');
    final now = DateTime.now();

    _sales[idx] = Sale(
      id: orig.id,
      createdAt: orig.createdAt,
      source: orig.source,
      customerId: orig.customerId,
      customerName: orig.customerName,
      paymentMode: orig.paymentMode,
      paidPaise: orig.paidPaise,
      duePaise: orig.duePaise,
      lines: orig.lines,
      reversedBySaleId: revId,
    );

    // Restore stock via append-only reversal movements
    for (final line in orig.lines) {
      _stockMovements.add(
        StockMovement(
          id: _nextId('mov'),
          itemId: line.itemId,
          deltaBase: line.qtyBase,
          reason: StockMovementReason.reversal,
          refId: revId,
          createdAt: now,
          note: 'Undo ${orig.id}',
        ),
      );
    }

    // Reverse Khata entry if any
    if (orig.customerId != null && orig.duePaise > 0) {
      _khataEntries.add(
        KhataEntry(
          id: _nextId('khata'),
          customerId: orig.customerId!,
          type: KhataEntryType.reversal,
          amountPaise: orig.duePaise,
          refSaleId: orig.id,
          createdAt: now,
          note: 'Undo sale ${orig.id}',
        ),
      );
    }

    _enqueueSyncOp('SALE_UNDO', 'Reversed ${orig.id}');
    _undoTimer?.cancel();
    _activeUndo = null;
    notifyListeners();
  }

  // Supplier Bill OCR (Stock In)
  void triggerSupplierBillOcr({String label = 'Wholesale Supplier Bill.jpg'}) {
    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: true,
        kind: ChatMessageKind.userPhoto,
        text: '📷 $label (${tr('supplierBillChip')})',
        timestamp: DateTime.now(),
      ),
    );

    final extracted = NlpParser.simulateSupplierBillOcr(_language);
    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: false,
        kind: ChatMessageKind.billConfirmation,
        text: 'OCR extracted ${extracted.length} items — tap Confirm & Save',
        timestamp: DateTime.now(),
        billLines: extracted,
      ),
    );
    notifyListeners();
  }

  void confirmSupplierBillCard(String messageId) {
    final idx = _chatMessages.indexWhere((m) => m.id == messageId);
    if (idx == -1) return;
    final msg = _chatMessages[idx];
    if (msg.confirmed || msg.billLines == null) return;

    final now = DateTime.now();
    for (final line in msg.billLines!) {
      if (line.itemId == null) continue;
      _stockMovements.add(
        StockMovement(
          id: _nextId('mov'),
          itemId: line.itemId!,
          deltaBase: line.qtyBase,
          reason: StockMovementReason.stockIn,
          refId: messageId,
          createdAt: now,
          note: 'Supplier Bill OCR',
        ),
      );
    }

    _chatMessages[idx] = msg.copyWith(confirmed: true);
    _enqueueSyncOp('STOCK_IN_OCR', 'Refilled ${msg.billLines!.length} items');
    notifyListeners();
  }

  // Khata actions
  void addCustomer({
    required String name,
    required String phone,
    AppLanguage language = AppLanguage.te,
    String? locality,
  }) {
    _customers.add(
      Customer(
        id: _nextId('cust'),
        name: name,
        phone: phone,
        language: language,
        locality: locality,
      ),
    );
    _enqueueSyncOp('CUSTOMER_ADD', name);
    notifyListeners();
  }

  void addKhataCredit({
    required String customerId,
    required int amountPaise,
    required String note,
  }) {
    _khataEntries.add(
      KhataEntry(
        id: _nextId('khata'),
        customerId: customerId,
        type: KhataEntryType.credit,
        amountPaise: amountPaise,
        createdAt: DateTime.now(),
        note: note.isEmpty ? 'Manual credit' : note,
      ),
    );
    _enqueueSyncOp('KHATA_CREDIT', AppStrings.formatRupees(amountPaise));
    notifyListeners();
  }

  void recordKhataPayment({
    required String customerId,
    required int amountPaise,
    required PaymentMode mode,
    required String note,
  }) {
    _khataEntries.add(
      KhataEntry(
        id: _nextId('khata'),
        customerId: customerId,
        type: KhataEntryType.payment,
        amountPaise: amountPaise,
        paymentMode: mode,
        createdAt: DateTime.now(),
        note: note.isEmpty ? '${mode.name.toUpperCase()} payment' : note,
      ),
    );
    _enqueueSyncOp('KHATA_PAYMENT', AppStrings.formatRupees(amountPaise));
    notifyListeners();
  }

  // Human-in-the-Loop WhatsApp Reminder & Restock Drafts
  void createDuesReminderDraft(String customerId) {
    final customer = _customers.firstWhere((c) => c.id == customerId);
    if (customer.optedOut) return;
    final due = customerBalancePaise(customerId);
    if (due <= 0) return;

    final formattedDue = AppStrings.formatRupees(due);
    final String draftText;
    switch (customer.language) {
      case AppLanguage.te:
        draftText =
            'నమస్కారం ${customer.name} గారు 🙏, శ్రీ లక్ష్మి కిరాణా స్టోర్ నుండి. మీ ఖాతా బాకీ $formattedDue ఉంది. వీలైనప్పుడు పంపగలరు. ధన్యవాదాలు!';
        break;
      case AppLanguage.hi:
        draftText =
            'नमस्ते ${customer.name} जी 🙏, श्री लक्ष्मी किराना स्टोर से। आपका खाता बकाया $formattedDue है। कृपया सुविधा अनुसार भेज दें। धन्यवाद!';
        break;
      case AppLanguage.en:
        draftText =
            'Namaste ${customer.name} garu 🙏, from Sri Lakshmi Kirana Store. Your pending khata balance is $formattedDue. Please pay at your convenience. Thank you!';
        break;
    }

    final draft = MessageDraft(
      id: _nextId('draft'),
      targetId: customer.id,
      targetName: customer.name,
      targetPhone: customer.phone,
      kind: DraftKind.duesReminder,
      text: draftText,
      language: customer.language,
      status: DraftStatus.draft,
      createdAt: DateTime.now(),
    );
    _drafts.add(draft);
    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: false,
        kind: ChatMessageKind.draftApproval,
        text: draftText,
        timestamp: DateTime.now(),
        draftId: draft.id,
      ),
    );
    notifyListeners();
  }

  void createRestockDraft(Item item) {
    final current = currentStockBase(item.id);
    final friendlyCurrent = item.baseUnit.formatQuantity(current);
    final String text =
        'Namaste Annapurna Wholesale 🙏, please send 20 ${item.baseUnit.unitLabel} of ${item.nameFor(AppLanguage.en)} today (current stock: $friendlyCurrent). — Sri Lakshmi Kirana Store';

    final draft = MessageDraft(
      id: _nextId('draft'),
      targetId: item.id,
      targetName: 'Annapurna Wholesale',
      targetPhone: '+91 90000 88776',
      kind: DraftKind.restockOrder,
      text: text,
      language: AppLanguage.en,
      status: DraftStatus.draft,
      createdAt: DateTime.now(),
    );
    _drafts.add(draft);
    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: false,
        kind: ChatMessageKind.draftApproval,
        text: text,
        timestamp: DateTime.now(),
        draftId: draft.id,
      ),
    );
    notifyListeners();
  }

  void approveAndSendDraft(String draftId, {String? editedText}) {
    final idx = _drafts.indexWhere((d) => d.id == draftId);
    if (idx == -1) return;
    final updated = _drafts[idx].copyWith(
      text: editedText ?? _drafts[idx].text,
      status: DraftStatus.sent,
      approvedAt: DateTime.now(),
    );
    _drafts[idx] = updated;
    _enqueueSyncOp('WHATSAPP_SEND', 'Sent to ${updated.targetName}');
    notifyListeners();

    if (!_isOffline) {
      if (updated.kind == DraftKind.restockOrder) {
        unawaited(
          N8nService.sendAction(
            action: 'approve_restock',
            payload: {
              'item': updated.targetId,
              'qty_to_order': 10,
              'supplier': updated.targetName,
              'message': updated.text,
            },
          ),
        );
      } else {
        final dueRs = (customerBalancePaise(updated.targetId) / 100).round();
        unawaited(
          N8nService.sendAction(
            action: 'send_reminder',
            payload: {
              'customer': updated.targetName,
              'amount_due': dueRs,
              'message': updated.text,
            },
          ),
        );
      }
    }
  }

  void discardDraft(String draftId) {
    final idx = _drafts.indexWhere((d) => d.id == draftId);
    if (idx == -1) return;
    _drafts[idx] = _drafts[idx].copyWith(status: DraftStatus.discarded);
    notifyListeners();
  }

  /// Simulates n8n receiving an inbound WhatsApp reply and updating promise badge.
  WhatsAppReplyParseResult simulateCustomerReply(
    String customerId,
    String replyText,
  ) {
    final parsed = NlpParser.parseWhatsAppReply(replyText, DateTime.now());
    final idx = _customers.indexWhere((c) => c.id == customerId);
    if (idx != -1) {
      if (parsed.intent == 'opt_out') {
        _customers[idx] = _customers[idx].copyWith(optedOut: true);
      } else if (parsed.intent == 'promise_to_pay' &&
          parsed.promisedLabel != null) {
        _customers[idx] = _customers[idx].copyWith(
          promisedDate: parsed.promisedDate,
          promisedLabel: parsed.promisedLabel,
        );
      }
      _chatMessages.add(
        ChatMessage(
          id: _nextId('msg'),
          isFromUser: false,
          kind: ChatMessageKind.systemInfo,
          text:
              'WhatsApp reply from ${_customers[idx].name}: "$replyText" → ${parsed.promisedLabel ?? parsed.intent}',
          timestamp: DateTime.now(),
        ),
      );
      _enqueueSyncOp('WHATSAPP_INBOUND', '${_customers[idx].name}: $replyText');
      notifyListeners();
    }
    return parsed;
  }

  void loadDemoData() {
    _items.clear();
    _prices.clear();
    _stockMovements.clear();
    _sales.clear();
    _customers.clear();
    _khataEntries.clear();
    _drafts.clear();
    _chatMessages.clear();
    _syncQueue.clear();
    _activeUndo = null;

    final now = DateTime.now();
    final morning830 = DateTime(now.year, now.month, now.day, 8, 30);

    for (final def in StarterPackData.items) {
      _items.add(def.item);
      if (def.item.id == 'sugar') {
        // Historical price ₹45/kg -> updated to ₹50/kg (always in the past)
        _prices.add(
          ItemPrice(
            id: _nextId('price'),
            itemId: 'sugar',
            sellPricePaise: 4500,
            costPricePaise: 3800,
            effectiveFrom: now.subtract(const Duration(hours: 3)),
          ),
        );
        _prices.add(
          ItemPrice(
            id: _nextId('price'),
            itemId: 'sugar',
            sellPricePaise: 5000,
            costPricePaise: 4200,
            effectiveFrom: now.subtract(const Duration(hours: 1)),
          ),
        );
      } else {
        _prices.add(
          ItemPrice(
            id: _nextId('price'),
            itemId: def.item.id,
            sellPricePaise: def.sellPricePaise,
            costPricePaise: def.costPricePaise,
            effectiveFrom: now.subtract(const Duration(hours: 3)),
          ),
        );
      }

      _stockMovements.add(
        StockMovement(
          id: _nextId('mov'),
          itemId: def.item.id,
          deltaBase: def.initialStockBase,
          reason: StockMovementReason.stockIn,
          refId: 'opening_stock',
          createdAt: now.subtract(const Duration(hours: 3)),
        ),
      );
    }

    _customers.addAll(StarterPackData.initialCustomers);

    // 8:30 AM Sugar sale locked at ₹45/kg (demonstrates price-locking!)
    _sales.add(
      Sale(
        id: _nextId('sale'),
        createdAt: morning830,
        source: SaleSource.voice,
        paymentMode: PaymentMode.cash,
        paidPaise: 9000,
        duePaise: 0,
        lines: const [
          SaleLine(
            id: 'sl_morning_1',
            itemId: 'sugar',
            itemNameSnapshot: 'Sugar',
            baseUnit: BaseUnit.g,
            qtyBase: 2000,
            unitPriceSnapshotPaise: 4500, // Locked at ₹45/kg!
            costPriceSnapshotPaise: 3800,
            lineTotalPaise: 9000,
            lineProfitPaise: 1400,
          ),
        ],
      ),
    );

    // Suresh Khata history: +₹400 credit, -₹200 payment => ₹200 due
    _khataEntries.add(
      KhataEntry(
        id: _nextId('khata'),
        customerId: 'cust_suresh',
        type: KhataEntryType.credit,
        amountPaise: 40000,
        createdAt: now.subtract(const Duration(days: 2)),
        note: 'Monthly groceries (Rice, Dal)',
      ),
    );
    _khataEntries.add(
      KhataEntry(
        id: _nextId('khata'),
        customerId: 'cust_suresh',
        type: KhataEntryType.payment,
        amountPaise: 20000,
        paymentMode: PaymentMode.upi,
        createdAt: now.subtract(const Duration(days: 1)),
        note: 'UPI partial payment',
      ),
    );

    // Ramesh Khata history: ₹90 due
    _khataEntries.add(
      KhataEntry(
        id: _nextId('khata'),
        customerId: 'cust_ramesh',
        type: KhataEntryType.credit,
        amountPaise: 9000,
        createdAt: now.subtract(const Duration(hours: 4)),
        note: '2kg Sugar + 1L Oil (paid ₹150)',
      ),
    );

    // Welcome message in Chat
    _chatMessages.add(
      ChatMessage(
        id: _nextId('msg'),
        isFromUser: false,
        kind: ChatMessageKind.systemInfo,
        text:
            'Namaste Raju garu! Tap the Mic or quick chips below to log a sale in Telugu, Hindi, or English, or snap a Supplier Bill.',
        timestamp: now,
      ),
    );

    notifyListeners();
  }
}
