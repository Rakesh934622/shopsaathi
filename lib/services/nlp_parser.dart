import '../l10n/app_strings.dart';
import '../models/shop_models.dart';

class SaleParseResult {
  final List<ParsedSaleLineDraft> lines;
  final String? customerId;
  final String? customerName;
  final int? paidPaise;
  final bool isCreditTag;

  const SaleParseResult({
    required this.lines,
    this.customerId,
    this.customerName,
    this.paidPaise,
    this.isCreditTag = false,
  });
}

class WhatsAppReplyParseResult {
  final String intent; // promise_to_pay, opt_out, unclear
  final DateTime? promisedDate;
  final String? promisedLabel;
  final double confidence;

  const WhatsAppReplyParseResult({
    required this.intent,
    this.promisedDate,
    this.promisedLabel,
    required this.confidence,
  });
}

class NlpParser {
  /// Parses messy Telugu / Hindi / English sale input into structured lines
  /// with exact base-unit math and reverse-rupee calculation.
  static SaleParseResult parseSaleInput({
    required String input,
    required List<Item> items,
    required List<Customer> customers,
    required AppLanguage currentLang,
    required ItemPrice Function(String itemId) currentPriceLookup,
  }) {
    final normalized = input.trim();
    final lower = normalized.toLowerCase();

    // 1. Detect customer name
    String? detectedCustId;
    String? detectedCustName;
    for (final c in customers) {
      if (lower.contains(c.name.toLowerCase())) {
        detectedCustId = c.id;
        detectedCustName = c.name;
        break;
      }
    }

    // 2. Detect payment amount in both word orders:
    //    "paid ₹150", "paid 150", "₹150 paid", "150 rs paid", "50 diya", "50 ichadu"
    int? paidPaise;
    final paidRegex = RegExp(
      r'(?:(?:paid|pay|ichadu|diya|ఇచ్చాడు|दिया)\s*(?:₹|rs\.?|rupees)?\s*(\d+(?:\.\d+)?))|(?:(?:₹|rs\.?|rupees)?\s*(\d+(?:\.\d+)?)\s*(?:₹|rs\.?|rupees)?\s*(?:paid|ichadu|diya|ఇచ్చాడు|दिया))',
      caseSensitive: false,
    );
    final paidMatch = paidRegex.firstMatch(lower);
    if (paidMatch != null) {
      final rawNum = paidMatch.group(1) ?? paidMatch.group(2) ?? '';
      final val = double.tryParse(rawNum);
      if (val != null) {
        paidPaise = (val * 100).round();
      }
    }

    final bool isCreditTag = lower.contains('khata') ||
        lower.contains('udhaar') ||
        lower.contains('due') ||
        lower.contains('బాకీ') ||
        lower.contains('उधार') ||
        paidPaise != null;

    // 3. Split clauses by comma, "and", "మరియు", "aur"
    final cleanedForClauses = lower
        .replaceAll(paidRegex, '')
        .replaceAll(RegExp(r'\b(rest due|baaki|due|khata lo|ki khata lo)\b'), '');

    final rawSegments = cleanedForClauses
        .split(RegExp(r'[,;\n]+|\band\b|\baur\b|\bmariyu\b'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();

    final lines = <ParsedSaleLineDraft>[];

    for (final seg in rawSegments) {
      // Skip segments that are just customer name or filler words
      if (detectedCustName != null &&
          seg.replaceAll(detectedCustName.toLowerCase(), '').trim().isEmpty) {
        continue;
      }

      final matchedItem = _matchItem(seg, items);

      // Check reverse-rupee pattern: "₹30 sugar", "30 rs sugar", "sugar 30 rs", "sugar for 30"
      final rupeeMatch = RegExp(
        r'(?:₹\s*(\d+(?:\.\d+)?))|(?:(\d+(?:\.\d+)?)\s*(?:rs\.?|rupees|₹))|(?:\bfor\s+(\d+(?:\.\d+)?)\b)',
        caseSensitive: false,
      ).firstMatch(seg);

      // Check fraction / colloquial weights FIRST so "1/2 kg" isn't read as "2 kg"
      int? qtyBaseOverride;
      if (RegExp(r'\b(1/2|0\.5|aadha|half|ara)\b').hasMatch(seg)) {
        qtyBaseOverride = 500;
      } else if (RegExp(r'\b(1/4|0\.25|pav|quarter)\b').hasMatch(seg)) {
        qtyBaseOverride = 250;
      } else if (RegExp(r'\b(3/4|0\.75)\b').hasMatch(seg)) {
        qtyBaseOverride = 750;
      }

      // Check explicit quantity + unit: "450g", "2kg", "1.5 kg", "1L", "500ml", "6 pcs", "1 dozen"
      final qtyMatch = qtyBaseOverride != null
          ? null
          : RegExp(
              r'(\d+(?:\.\d+)?)\s*(kg|kilo|g|gm|gms|grams?|l|ltr|litre|liter|ml|pcs|pc|piece|pieces|dozen)\b',
              caseSensitive: false,
            ).firstMatch(seg);

      // Check bare number (e.g. "5 eggs", "3 soap", "2 sugar")
      final bareNumMatch = RegExp(r'\b(\d+(?:\.\d+)?)\b').firstMatch(seg);

      if (matchedItem == null) {
        // Unmatched item: provide top-3 suggestions for user picker (FR-3.10)
        final suggestions = items.take(3).map((e) => e.id).toList();
        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: null,
            itemName: seg,
            baseUnit: BaseUnit.g,
            qtyBase: 1000,
            unitPricePaise: 5000,
            lineTotalPaise: 5000,
            confidence: 0.3,
            suggestionItemIds: suggestions,
          ),
        );
        continue;
      }

      final price = currentPriceLookup(matchedItem.id);
      final int unitPrice = price.sellPricePaise;
      final int divisor = matchedItem.baseUnit.rateBaseDivisor;

      if (rupeeMatch != null) {
        final rsStr = rupeeMatch.group(1) ??
            rupeeMatch.group(2) ??
            rupeeMatch.group(3) ??
            '0';
        final rs = double.tryParse(rsStr) ?? 0;
        final amountPaise = (rs * 100).round();
        final int qtyBase = unitPrice > 0
            ? ((amountPaise * divisor) / unitPrice).round()
            : divisor;

        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: matchedItem.id,
            itemName: matchedItem.nameFor(currentLang),
            baseUnit: matchedItem.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: unitPrice,
            lineTotalPaise: amountPaise,
            isReverseRupee: true,
            confidence: 0.96,
          ),
        );
      } else if (qtyMatch != null) {
        final numVal = double.tryParse(qtyMatch.group(1) ?? '1') ?? 1;
        final unitStr = (qtyMatch.group(2) ?? '').toLowerCase();
        int qtyBase;
        if (unitStr == 'kg' ||
            unitStr == 'kilo' ||
            unitStr == 'l' ||
            unitStr == 'ltr' ||
            unitStr == 'litre' ||
            unitStr == 'liter') {
          qtyBase = (numVal * 1000).round();
        } else if (unitStr == 'dozen') {
          qtyBase = (numVal * 12).round();
        } else {
          qtyBase = numVal.round();
        }
        final int lineTotal = ((qtyBase * unitPrice) / divisor).round();
        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: matchedItem.id,
            itemName: matchedItem.nameFor(currentLang),
            baseUnit: matchedItem.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: unitPrice,
            lineTotalPaise: lineTotal,
            confidence: 0.97,
          ),
        );
      } else if (qtyBaseOverride != null &&
          matchedItem.baseUnit != BaseUnit.pcs) {
        final int qtyBase = qtyBaseOverride;
        final int lineTotal = ((qtyBase * unitPrice) / divisor).round();
        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: matchedItem.id,
            itemName: matchedItem.nameFor(currentLang),
            baseUnit: matchedItem.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: unitPrice,
            lineTotalPaise: lineTotal,
            confidence: 0.94,
          ),
        );
      } else if (bareNumMatch != null) {
        final numVal = double.tryParse(bareNumMatch.group(1) ?? '1') ?? 1;
        final int qtyBase = (numVal * divisor).round();
        final int lineTotal = ((qtyBase * unitPrice) / divisor).round();
        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: matchedItem.id,
            itemName: matchedItem.nameFor(currentLang),
            baseUnit: matchedItem.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: unitPrice,
            lineTotalPaise: lineTotal,
            confidence: 0.91,
          ),
        );
      } else {
        // Default 1 rate-unit (1kg / 1L / 1pc)
        final int qtyBase = divisor;
        lines.add(
          ParsedSaleLineDraft(
            rawText: seg,
            itemId: matchedItem.id,
            itemName: matchedItem.nameFor(currentLang),
            baseUnit: matchedItem.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: unitPrice,
            lineTotalPaise: unitPrice,
            confidence: 0.85,
          ),
        );
      }
    }

    return SaleParseResult(
      lines: lines,
      customerId: detectedCustId,
      customerName: detectedCustName,
      paidPaise: paidPaise,
      isCreditTag: isCreditTag,
    );
  }

  static Item? _matchItem(String segment, List<Item> items) {
    final s = segment.toLowerCase();
    // Longest alias match first for precision (e.g. "toor dal" before "dal")
    Item? bestItem;
    int bestLen = 0;
    for (final item in items) {
      if (item.archived) continue;
      for (final alias in item.aliases) {
        final a = alias.toLowerCase();
        if (s.contains(a) && a.length > bestLen) {
          bestLen = a.length;
          bestItem = item;
        }
      }
    }
    return bestItem;
  }

  /// Parses WhatsApp customer replies like "Repu morning istha anna" or "STOP".
  static WhatsAppReplyParseResult parseWhatsAppReply(
    String rawText,
    DateTime nowIst,
  ) {
    final lower = rawText.toLowerCase().trim();
    if (lower == 'stop' || lower.contains('unsubscribe') || lower.contains('do not message')) {
      return const WhatsAppReplyParseResult(
        intent: 'opt_out',
        confidence: 0.99,
      );
    }

    if (lower.contains('repu') ||
        lower.contains('tomorrow') ||
        lower.contains('kal') ||
        lower.contains('రేపు') ||
        lower.contains('कल')) {
      final tmr = DateTime(nowIst.year, nowIst.month, nowIst.day)
          .add(const Duration(days: 1));
      return WhatsAppReplyParseResult(
        intent: 'promise_to_pay',
        promisedDate: tmr,
        promisedLabel: 'Promised: Tomorrow',
        confidence: 0.95,
      );
    }

    if (lower.contains('today') ||
        lower.contains('evening') ||
        lower.contains('night') ||
        lower.contains('ee roju') ||
        lower.contains('aaj')) {
      final today = DateTime(nowIst.year, nowIst.month, nowIst.day);
      return WhatsAppReplyParseResult(
        intent: 'promise_to_pay',
        promisedDate: today,
        promisedLabel: 'Promised: Today',
        confidence: 0.92,
      );
    }

    if (lower.contains('tuesday') ||
        lower.contains('monday') ||
        lower.contains('friday') ||
        lower.contains('next week') ||
        lower.contains('istha') ||
        lower.contains('dunga') ||
        lower.contains('pay')) {
      final later = DateTime(nowIst.year, nowIst.month, nowIst.day)
          .add(const Duration(days: 2));
      return WhatsAppReplyParseResult(
        intent: 'promise_to_pay',
        promisedDate: later,
        promisedLabel: 'Promised: This Week',
        confidence: 0.88,
      );
    }

    return const WhatsAppReplyParseResult(
      intent: 'unclear',
      confidence: 0.45,
    );
  }

  /// Simulates n8n Vision OCR extraction from a supplier bill photo.
  static List<ParsedBillLineDraft> simulateSupplierBillOcr(AppLanguage lang) {
    return [
      ParsedBillLineDraft(
        itemId: 'sugar',
        itemName: lang == AppLanguage.te
            ? 'చక్కెర (Sugar)'
            : lang == AppLanguage.hi
                ? 'चीनी (Sugar)'
                : 'Sugar',
        baseUnit: BaseUnit.g,
        qtyBase: 20000, // 20 kg
        supplierRatePaise: 4200,
      ),
      ParsedBillLineDraft(
        itemId: 'sunflower_oil',
        itemName: lang == AppLanguage.te
            ? 'సన్‌ఫ్లవర్ ఆయిల్'
            : lang == AppLanguage.hi
                ? 'सूरजमुखी तेल (Oil)'
                : 'Sunflower Oil',
        baseUnit: BaseUnit.ml,
        qtyBase: 15000, // 15 L
        supplierRatePaise: 12200,
      ),
      ParsedBillLineDraft(
        itemId: 'bath_soap',
        itemName: lang == AppLanguage.te
            ? 'సబ్బు (Soap)'
            : lang == AppLanguage.hi
                ? 'नहाने का साबुन'
                : 'Bath Soap (Bar)',
        baseUnit: BaseUnit.pcs,
        qtyBase: 24, // 24 pcs
        supplierRatePaise: 2900,
      ),
    ];
  }
}
