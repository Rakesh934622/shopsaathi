import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../../offline/local_db.dart';
import '../../offline/sync_engine.dart';

class ParsedDraftLine {
  int itemId;
  String itemName;
  String baseUnit;
  int qtyBase;
  int unitPricePaise;
  int costPricePaise;
  int lineTotalPaise;
  bool isReverseCalculated;

  ParsedDraftLine({
    required this.itemId,
    required this.itemName,
    required this.baseUnit,
    required this.qtyBase,
    required this.unitPricePaise,
    required this.costPricePaise,
    required this.lineTotalPaise,
    required this.isReverseCalculated,
  });
}

class ShopState extends ChangeNotifier {
  final LocalDb db;
  final SyncEngine syncEngine;
  final _uuid = const Uuid();

  Locale _locale = const Locale('te');
  bool _onboarded = false;
  bool _autoConfirmHighConfidence = false;

  List<LocalItem> _items = [];
  List<LocalSale> _sales = [];
  List<LocalCustomer> _customers = [];

  ShopState({required this.db, required this.syncEngine});

  Locale get locale => _locale;
  String get langCode => _locale.languageCode;
  bool get onboarded => _onboarded;
  bool get autoConfirmHighConfidence => _autoConfirmHighConfidence;
  List<LocalItem> get items => List.unmodifiable(_items);
  List<LocalSale> get sales => List.unmodifiable(_sales);
  List<LocalCustomer> get customers => List.unmodifiable(_customers);

  LocalCustomer customerById(int id) =>
      _customers.firstWhere((c) => c.id == id);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString('shopsaathi_lang') ?? 'te';
    _locale = Locale(savedLang);
    _onboarded = prefs.getBool('shopsaathi_onboarded') ?? false;
    _autoConfirmHighConfidence = prefs.getBool('shopsaathi_autoconfirm') ?? false;

    _items = await db.loadItems();
    _sales = await db.loadSales();
    _customers = await db.loadCustomers();

    if (_customers.isEmpty) {
      _customers = [
        LocalCustomer(
          id: 1,
          name: 'Suresh',
          phone: '+919876543210',
          language: 'te',
          entries: [],
        ),
        LocalCustomer(
          id: 2,
          name: 'Ramesh',
          phone: '+919876543211',
          language: 'te',
          promisedBadge: 'Promised: Tomorrow',
          entries: [
            LocalKhataEntry(
              id: 'seed-1',
              type: 'credit',
              amountPaise: 35000,
              createdAt: DateTime.now().subtract(const Duration(days: 2)),
              note: 'Groceries',
            ),
          ],
        ),
      ];
      await db.saveCustomers(_customers);
    }

    await syncEngine.init();
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    _locale = Locale(code);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('shopsaathi_lang', code);
    notifyListeners();
  }

  Future<void> setAutoConfirm(bool value) async {
    _autoConfirmHighConfidence = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('shopsaathi_autoconfirm', value);
    notifyListeners();
  }

  Future<void> loadStarterPack() async {
    if (_items.isEmpty) {
      _items = _buildStarterItems();
      await db.saveItems(_items);
    }
    _onboarded = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('shopsaathi_onboarded', true);
    await syncEngine.enqueueAndTrySync('starter_pack', {'shopName': 'Sri Lakshmi Kirana Store'});
    notifyListeners();
  }

  Future<void> updateItemPrice(int itemId, int sellPaise, int costPaise) async {
    if (sellPaise <= 0 || costPaise < 0) return;
    final idx = _items.indexWhere((i) => i.id == itemId);
    if (idx == -1) return;
    _items[idx].sellPricePerUnitPaise = sellPaise;
    _items[idx].costPricePerUnitPaise = costPaise;
    await db.saveItems(_items);
    await syncEngine.enqueueAndTrySync('price_update', {
      'itemId': itemId,
      'sellPaise': sellPaise,
      'costPaise': costPaise,
    });
    notifyListeners();
  }

  /// Parses voice/text input like "₹30 sugar ivvu, 450g toor dal ivvu"
  List<ParsedDraftLine> parseSaleInput(String input) {
    final parts = input.split(RegExp(r'[,;\n]+'));
    final result = <ParsedDraftLine>[];

    for (final rawPart in parts) {
      final part = rawPart.trim();
      if (part.isEmpty) continue;

      final matched = _matchItem(part);
      if (matched == null) continue;

      final moneyMatch = RegExp(r'(?:₹|rs\.?\s*)(\d+(?:\.\d+)?)', caseSensitive: false).firstMatch(part);
      final qtyMatch = RegExp(r'(\d+(?:\.\d+)?)\s*(kg|g|gm|gms|l|ltr|ml|pcs|pc|dozen|pav|aadha kilo)', caseSensitive: false)
          .firstMatch(part);

      final divisor = (matched.baseUnit == 'g' || matched.baseUnit == 'ml') ? 1000 : 1;

      if (moneyMatch != null && matched.sellPricePerUnitPaise > 0) {
        final rupees = double.parse(moneyMatch.group(1)!);
        final amountPaise = (rupees * 100).round();
        final qtyBase = ((amountPaise * divisor) / matched.sellPricePerUnitPaise).round();
        if (amountPaise <= 0 || qtyBase <= 0) continue;
        result.add(
          ParsedDraftLine(
            itemId: matched.id,
            itemName: matched.localizedName(langCode),
            baseUnit: matched.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: matched.sellPricePerUnitPaise,
            costPricePaise: matched.costPricePerUnitPaise,
            lineTotalPaise: amountPaise,
            isReverseCalculated: true,
          ),
        );
      } else if (qtyMatch != null && matched.sellPricePerUnitPaise > 0) {
        final rawQty = double.parse(qtyMatch.group(1)!);
        final unit = qtyMatch.group(2)!.toLowerCase();
        if (rawQty <= 0) continue;
        var qtyBase = rawQty.round();
        if (unit == 'kg' || unit == 'l' || unit == 'ltr') {
          qtyBase = (rawQty * 1000).round();
        } else if (unit == 'dozen') {
          qtyBase = (rawQty * 12).round();
        } else if (unit == 'pav') {
          qtyBase = (rawQty * 250).round();
        } else if (unit == 'aadha kilo') {
          qtyBase = 500;
        }
        final totalPaise = ((qtyBase * matched.sellPricePerUnitPaise) / divisor).round();
        result.add(
          ParsedDraftLine(
            itemId: matched.id,
            itemName: matched.localizedName(langCode),
            baseUnit: matched.baseUnit,
            qtyBase: qtyBase,
            unitPricePaise: matched.sellPricePerUnitPaise,
            costPricePaise: matched.costPricePerUnitPaise,
            lineTotalPaise: totalPaise,
            isReverseCalculated: false,
          ),
        );
      }
    }
    return result;
  }

  LocalItem? _matchItem(String text) {
    final q = text.toLowerCase();
    for (final item in _items) {
      if (q.contains(item.nameEn.toLowerCase()) ||
          q.contains(item.nameTe.toLowerCase()) ||
          q.contains(item.nameHi.toLowerCase())) {
        return item;
      }
      for (final a in item.aliases) {
        if (q.contains(a.toLowerCase())) return item;
      }
    }
    return null;
  }

  Future<LocalSale> commitSale(List<ParsedDraftLine> draftLines, {String paymentMode = 'cash'}) async {
    final saleLines = draftLines
        .map((d) => LocalSaleLine(
              itemId: d.itemId,
              itemName: d.itemName,
              baseUnit: d.baseUnit,
              qtyBase: d.qtyBase,
              unitPriceSnapshotPaise: d.unitPricePaise,
              costPriceSnapshotPaise: d.costPricePaise,
              lineTotalPaise: d.lineTotalPaise,
            ))
        .toList();

    final total = saleLines.fold<int>(0, (sum, l) => sum + l.lineTotalPaise);
    final sale = LocalSale(
      id: _uuid.v4(),
      createdAt: DateTime.now(),
      lines: saleLines,
      totalPaise: total,
      paymentMode: paymentMode,
    );

    for (final l in saleLines) {
      final idx = _items.indexWhere((i) => i.id == l.itemId);
      if (idx != -1) {
        _items[idx].stockBase -= l.qtyBase;
      }
    }
    _sales.insert(0, sale);
    await db.saveItems(_items);
    await db.saveSales(_sales);
    await syncEngine.enqueueAndTrySync('sale', sale.toJson());
    notifyListeners();
    return sale;
  }

  Future<void> reverseSale(String saleId) async {
    final idx = _sales.indexWhere((s) => s.id == saleId);
    if (idx == -1 || _sales[idx].isReversed) return;
    final sale = _sales[idx];
    for (final l in sale.lines) {
      final itemIdx = _items.indexWhere((i) => i.id == l.itemId);
      if (itemIdx != -1) {
        _items[itemIdx].stockBase += l.qtyBase;
      }
    }
    _sales[idx] = sale.copyWith(isReversed: true);
    await db.saveItems(_items);
    await db.saveSales(_sales);
    await syncEngine.enqueueAndTrySync('sale_reversal', {'saleId': saleId});
    notifyListeners();
  }

  Future<void> applyStockIn(Map<int, int> itemDeltaBase) async {
    for (final entry in itemDeltaBase.entries) {
      final idx = _items.indexWhere((i) => i.id == entry.key);
      if (idx != -1) {
        _items[idx].stockBase += entry.value;
      }
    }
    await db.saveItems(_items);
    await syncEngine.enqueueAndTrySync('stock_in', {
      'deltas': itemDeltaBase.map((k, v) => MapEntry(k.toString(), v)),
    });
    notifyListeners();
  }

  Future<void> addKhataEntry(int customerId, String type, int amountPaise, String note) async {
    if (amountPaise <= 0) return;
    final idx = _customers.indexWhere((c) => c.id == customerId);
    if (idx == -1) return;
    _customers[idx].entries.insert(
          0,
          LocalKhataEntry(
            id: _uuid.v4(),
            type: type,
            amountPaise: amountPaise,
            createdAt: DateTime.now(),
            note: note,
          ),
        );
    await db.saveCustomers(_customers);
    await syncEngine.enqueueAndTrySync('khata_$type', {
      'customerId': customerId,
      'amountPaise': amountPaise,
      'note': note,
    });
    notifyListeners();
  }

  Future<void> simulateCustomerReply(int customerId, String replyText) async {
    final idx = _customers.indexWhere((c) => c.id == customerId);
    if (idx == -1) return;
    final lower = replyText.toLowerCase();
    if (lower.contains('repu') || lower.contains('kal') || lower.contains('tomorrow')) {
      _customers[idx].promisedBadge = 'Promised: Tomorrow';
    } else if (lower.contains('today') || lower.contains('ivala') || lower.contains('aaj')) {
      _customers[idx].promisedBadge = 'Promised: Today';
    }
    await db.saveCustomers(_customers);
    notifyListeners();
  }

  // --- Home Dashboard KPIs (today's sales only, in local time) ---
  static bool _isSameLocalDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  int get todaySalesPaise {
    final now = DateTime.now();
    return _sales
        .where((s) => !s.isReversed && _isSameLocalDay(s.createdAt, now))
        .fold<int>(0, (sum, s) => sum + s.totalPaise);
  }

  int get estimatedProfitPaise {
    final now = DateTime.now();
    var profit = 0;
    for (final s in _sales) {
      if (s.isReversed || !_isSameLocalDay(s.createdAt, now)) continue;
      for (final l in s.lines) {
        final divisor = (l.baseUnit == 'g' || l.baseUnit == 'ml') ? 1000 : 1;
        final margin = l.unitPriceSnapshotPaise - l.costPriceSnapshotPaise;
        profit += ((margin * l.qtyBase) / divisor).round();
      }
    }
    return profit;
  }

  List<LocalItem> get lowStockItems =>
      _items.where((i) => i.stockBase <= i.lowStockThresholdBase).toList();

  List<LocalCustomer> get promisedCustomers =>
      _customers.where((c) => c.promisedBadge != null).toList();

  int get totalOutstandingKhataPaise =>
      _customers.fold<int>(0, (sum, c) => sum + (c.pendingBalancePaise > 0 ? c.pendingBalancePaise : 0));

  List<LocalItem> _buildStarterItems() => [
        LocalItem(id: 1, nameEn: 'Sugar', nameTe: 'చక్కెర', nameHi: 'चीनी', aliases: ['sugar', 'chakkera', 'cheeni'], baseUnit: 'g', lowStockThresholdBase: 5000, sellPricePerUnitPaise: 4500, costPricePerUnitPaise: 4000, stockBase: 12400),
        LocalItem(id: 2, nameEn: 'Toor Dal', nameTe: 'కందిపప్పు', nameHi: 'तूर दाल', aliases: ['toor dal', 'kandipappu', 'arhar'], baseUnit: 'g', lowStockThresholdBase: 3000, sellPricePerUnitPaise: 14000, costPricePerUnitPaise: 12500, stockBase: 8500),
        LocalItem(id: 3, nameEn: 'Sona Masoori Rice', nameTe: 'బియ్యం', nameHi: 'चावल', aliases: ['rice', 'biyyam', 'chawal'], baseUnit: 'g', lowStockThresholdBase: 10000, sellPricePerUnitPaise: 5800, costPricePerUnitPaise: 5000, stockBase: 25000),
        LocalItem(id: 4, nameEn: 'Sunflower Oil', nameTe: 'నూనె', nameHi: 'तेल', aliases: ['oil', 'nune', 'tel'], baseUnit: 'ml', lowStockThresholdBase: 5000, sellPricePerUnitPaise: 13500, costPricePerUnitPaise: 12000, stockBase: 4000),
        LocalItem(id: 5, nameEn: 'Salt', nameTe: 'ఉప్పు', nameHi: 'नमक', aliases: ['salt', 'uppu', 'namak'], baseUnit: 'g', lowStockThresholdBase: 3000, sellPricePerUnitPaise: 2800, costPricePerUnitPaise: 2200, stockBase: 6000),
        LocalItem(id: 6, nameEn: 'Tea Powder', nameTe: 'టీ పొడి', nameHi: 'चाय पत्ती', aliases: ['tea', 'chai'], baseUnit: 'g', lowStockThresholdBase: 1000, sellPricePerUnitPaise: 42000, costPricePerUnitPaise: 36000, stockBase: 1800),
        LocalItem(id: 7, nameEn: 'Wheat Flour (Atta)', nameTe: 'గోధుమ పిండి', nameHi: 'आटा', aliases: ['atta', 'godhuma pindi'], baseUnit: 'g', lowStockThresholdBase: 5000, sellPricePerUnitPaise: 4800, costPricePerUnitPaise: 4200, stockBase: 10000),
        LocalItem(id: 8, nameEn: 'Moong Dal', nameTe: 'పెసరపప్పు', nameHi: 'मूंग दाल', aliases: ['moong', 'pesarapappu'], baseUnit: 'g', lowStockThresholdBase: 2000, sellPricePerUnitPaise: 12000, costPricePerUnitPaise: 10500, stockBase: 4000),
        LocalItem(id: 9, nameEn: 'Bath Soap', nameTe: 'సబ్బు', nameHi: 'साबुन', aliases: ['soap', 'sabbu', 'sabun'], baseUnit: 'pcs', lowStockThresholdBase: 10, sellPricePerUnitPaise: 3600, costPricePerUnitPaise: 3000, stockBase: 24),
        LocalItem(id: 10, nameEn: 'Eggs', nameTe: 'గుడ్లు', nameHi: 'अंडे', aliases: ['egg', 'eggs', 'gudlu', 'ande'], baseUnit: 'pcs', lowStockThresholdBase: 12, sellPricePerUnitPaise: 700, costPricePerUnitPaise: 600, stockBase: 30),
      ];
}
