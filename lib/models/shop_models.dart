import '../l10n/app_strings.dart';

enum BaseUnit {
  g,
  ml,
  pcs;

  String get unitLabel {
    switch (this) {
      case BaseUnit.g:
        return 'kg';
      case BaseUnit.ml:
        return 'L';
      case BaseUnit.pcs:
        return 'pcs';
    }
  }

  /// Rate denominator in base units (1000g = 1kg, 1000ml = 1L, 1 pcs = 1 pc).
  int get rateBaseDivisor {
    switch (this) {
      case BaseUnit.g:
      case BaseUnit.ml:
        return 1000;
      case BaseUnit.pcs:
        return 1;
    }
  }

  String formatQuantity(int qtyBase) {
    final bool neg = qtyBase < 0;
    final int abs = qtyBase.abs();
    final String sign = neg ? '-' : '';
    switch (this) {
      case BaseUnit.g:
        if (abs >= 1000) {
          final kg = abs / 1000.0;
          final str = kg == kg.roundToDouble()
              ? kg.toInt().toString()
              : kg.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
          return '$sign$str kg';
        }
        return '$sign$abs g';
      case BaseUnit.ml:
        if (abs >= 1000) {
          final l = abs / 1000.0;
          final str = l == l.roundToDouble()
              ? l.toInt().toString()
              : l.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
          return '$sign$str L';
        }
        return '$sign$abs ml';
      case BaseUnit.pcs:
        return '$sign$abs pcs';
    }
  }
}

class Item {
  final String id;
  final Map<AppLanguage, String> names;
  final List<String> aliases;
  final BaseUnit baseUnit;
  final int lowStockThresholdBase;
  final bool archived;

  const Item({
    required this.id,
    required this.names,
    required this.aliases,
    required this.baseUnit,
    required this.lowStockThresholdBase,
    this.archived = false,
  });

  String nameFor(AppLanguage lang) =>
      names[lang] ?? names[AppLanguage.en] ?? id;
}

class ItemPrice {
  final String id;
  final String itemId;
  /// Selling price in paise per rate unit (per kg, per L, or per pc).
  final int sellPricePaise;
  /// Cost price in paise per rate unit (per kg, per L, or per pc).
  final int costPricePaise;
  final DateTime effectiveFrom;
  final String changedBy;

  const ItemPrice({
    required this.id,
    required this.itemId,
    required this.sellPricePaise,
    required this.costPricePaise,
    required this.effectiveFrom,
    this.changedBy = 'Raju garu',
  });
}

enum StockMovementReason { sale, stockIn, adjust, reversal }

class StockMovement {
  final String id;
  final String itemId;
  final int deltaBase;
  final StockMovementReason reason;
  final String refId;
  final DateTime createdAt;
  final String? note;

  const StockMovement({
    required this.id,
    required this.itemId,
    required this.deltaBase,
    required this.reason,
    required this.refId,
    required this.createdAt,
    this.note,
  });
}

enum SaleSource { voice, manual, chat }

enum PaymentMode { cash, upi, credit }

class SaleLine {
  final String id;
  final String itemId;
  final String itemNameSnapshot;
  final BaseUnit baseUnit;
  final int qtyBase;
  /// Locked selling price per rate unit (kg/L/pc) at the moment of sale.
  final int unitPriceSnapshotPaise;
  /// Locked cost price per rate unit at the moment of sale.
  final int costPriceSnapshotPaise;
  final int lineTotalPaise;
  final int lineProfitPaise;

  const SaleLine({
    required this.id,
    required this.itemId,
    required this.itemNameSnapshot,
    required this.baseUnit,
    required this.qtyBase,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
    required this.lineTotalPaise,
    required this.lineProfitPaise,
  });
}

class Sale {
  final String id;
  final DateTime createdAt;
  final SaleSource source;
  final String? customerId;
  final String? customerName;
  final PaymentMode paymentMode;
  final int paidPaise;
  final int duePaise;
  final List<SaleLine> lines;
  final String? reversedBySaleId;

  const Sale({
    required this.id,
    required this.createdAt,
    required this.source,
    this.customerId,
    this.customerName,
    required this.paymentMode,
    required this.paidPaise,
    required this.duePaise,
    required this.lines,
    this.reversedBySaleId,
  });

  int get totalPaise =>
      lines.fold<int>(0, (sum, line) => sum + line.lineTotalPaise);

  int get totalProfitPaise =>
      lines.fold<int>(0, (sum, line) => sum + line.lineProfitPaise);

  bool get isReversed => reversedBySaleId != null;
}

class Customer {
  final String id;
  final String name;
  final String phone;
  final AppLanguage language;
  final String? locality;
  final DateTime? promisedDate;
  final String? promisedLabel;
  final bool optedOut;

  const Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.language = AppLanguage.te,
    this.locality,
    this.promisedDate,
    this.promisedLabel,
    this.optedOut = false,
  });

  Customer copyWith({
    DateTime? promisedDate,
    String? promisedLabel,
    bool clearPromise = false,
    bool? optedOut,
  }) {
    return Customer(
      id: id,
      name: name,
      phone: phone,
      language: language,
      locality: locality,
      promisedDate: clearPromise ? null : (promisedDate ?? this.promisedDate),
      promisedLabel:
          clearPromise ? null : (promisedLabel ?? this.promisedLabel),
      optedOut: optedOut ?? this.optedOut,
    );
  }
}

enum KhataEntryType { credit, payment, reversal }

class KhataEntry {
  final String id;
  final String customerId;
  final KhataEntryType type;
  final int amountPaise;
  final PaymentMode? paymentMode;
  final String? refSaleId;
  final DateTime createdAt;
  final String note;

  const KhataEntry({
    required this.id,
    required this.customerId,
    required this.type,
    required this.amountPaise,
    this.paymentMode,
    this.refSaleId,
    required this.createdAt,
    required this.note,
  });
}

enum DraftKind { duesReminder, restockOrder }

enum DraftStatus { draft, approved, sent, discarded }

class MessageDraft {
  final String id;
  final String targetId;
  final String targetName;
  final String targetPhone;
  final DraftKind kind;
  final String text;
  final AppLanguage language;
  final DraftStatus status;
  final DateTime createdAt;
  final DateTime? approvedAt;

  const MessageDraft({
    required this.id,
    required this.targetId,
    required this.targetName,
    required this.targetPhone,
    required this.kind,
    required this.text,
    required this.language,
    required this.status,
    required this.createdAt,
    this.approvedAt,
  });

  MessageDraft copyWith({
    String? text,
    DraftStatus? status,
    DateTime? approvedAt,
  }) {
    return MessageDraft(
      id: id,
      targetId: targetId,
      targetName: targetName,
      targetPhone: targetPhone,
      kind: kind,
      text: text ?? this.text,
      language: language,
      status: status ?? this.status,
      createdAt: createdAt,
      approvedAt: approvedAt ?? this.approvedAt,
    );
  }
}

class SyncOp {
  final String clientOpId;
  final String type;
  final String summary;
  final DateTime createdAt;
  final bool synced;

  const SyncOp({
    required this.clientOpId,
    required this.type,
    required this.summary,
    required this.createdAt,
    this.synced = false,
  });

  SyncOp copyWith({bool? synced}) => SyncOp(
        clientOpId: clientOpId,
        type: type,
        summary: summary,
        createdAt: createdAt,
        synced: synced ?? this.synced,
      );
}

class ParsedSaleLineDraft {
  final String rawText;
  String? itemId;
  String itemName;
  BaseUnit baseUnit;
  int qtyBase;
  int unitPricePaise;
  int lineTotalPaise;
  bool isReverseRupee;
  double confidence;
  List<String> suggestionItemIds;

  ParsedSaleLineDraft({
    required this.rawText,
    required this.itemId,
    required this.itemName,
    required this.baseUnit,
    required this.qtyBase,
    required this.unitPricePaise,
    required this.lineTotalPaise,
    this.isReverseRupee = false,
    this.confidence = 0.95,
    this.suggestionItemIds = const [],
  });
}

class ParsedBillLineDraft {
  String? itemId;
  String itemName;
  BaseUnit baseUnit;
  int qtyBase;
  int? supplierRatePaise;
  bool matched;

  ParsedBillLineDraft({
    required this.itemId,
    required this.itemName,
    required this.baseUnit,
    required this.qtyBase,
    this.supplierRatePaise,
    this.matched = true,
  });
}

enum ChatMessageKind {
  userText,
  userVoice,
  userPhoto,
  saleConfirmation,
  billConfirmation,
  draftApproval,
  systemInfo,
}

class ChatMessage {
  final String id;
  final bool isFromUser;
  final ChatMessageKind kind;
  final String text;
  final DateTime timestamp;
  final List<ParsedSaleLineDraft>? saleDraftLines;
  final String? customerId;
  final String? customerName;
  final int? paidPaise;
  final bool confirmed;
  final List<ParsedBillLineDraft>? billLines;
  final String? draftId;

  const ChatMessage({
    required this.id,
    required this.isFromUser,
    required this.kind,
    required this.text,
    required this.timestamp,
    this.saleDraftLines,
    this.customerId,
    this.customerName,
    this.paidPaise,
    this.confirmed = false,
    this.billLines,
    this.draftId,
  });

  ChatMessage copyWith({
    bool? confirmed,
    String? text,
    List<ParsedSaleLineDraft>? saleDraftLines,
    List<ParsedBillLineDraft>? billLines,
  }) {
    return ChatMessage(
      id: id,
      isFromUser: isFromUser,
      kind: kind,
      text: text ?? this.text,
      timestamp: timestamp,
      saleDraftLines: saleDraftLines ?? this.saleDraftLines,
      customerId: customerId,
      customerName: customerName,
      paidPaise: paidPaise,
      confirmed: confirmed ?? this.confirmed,
      billLines: billLines ?? this.billLines,
      draftId: draftId,
    );
  }
}
