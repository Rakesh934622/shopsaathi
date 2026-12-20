import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalItem {
  final int id;
  final String nameEn;
  final String nameTe;
  final String nameHi;
  final List<String> aliases;
  final String baseUnit; // 'g', 'ml', 'pcs'
  final int lowStockThresholdBase;
  int sellPricePerUnitPaise;
  int costPricePerUnitPaise;
  int stockBase;

  LocalItem({
    required this.id,
    required this.nameEn,
    required this.nameTe,
    required this.nameHi,
    required this.aliases,
    required this.baseUnit,
    required this.lowStockThresholdBase,
    required this.sellPricePerUnitPaise,
    required this.costPricePerUnitPaise,
    required this.stockBase,
  });

  String localizedName(String lang) => switch (lang) {
        'te' => nameTe,
        'hi' => nameHi,
        _ => nameEn,
      };

  Map<String, dynamic> toJson() => {
        'id': id,
        'nameEn': nameEn,
        'nameTe': nameTe,
        'nameHi': nameHi,
        'aliases': aliases,
        'baseUnit': baseUnit,
        'lowStockThresholdBase': lowStockThresholdBase,
        'sellPricePerUnitPaise': sellPricePerUnitPaise,
        'costPricePerUnitPaise': costPricePerUnitPaise,
        'stockBase': stockBase,
      };

  factory LocalItem.fromJson(Map<String, dynamic> j) => LocalItem(
        id: j['id'] as int,
        nameEn: j['nameEn'] as String,
        nameTe: j['nameTe'] as String,
        nameHi: j['nameHi'] as String,
        aliases: List<String>.from(j['aliases'] as List),
        baseUnit: j['baseUnit'] as String,
        lowStockThresholdBase: j['lowStockThresholdBase'] as int,
        sellPricePerUnitPaise: j['sellPricePerUnitPaise'] as int,
        costPricePerUnitPaise: j['costPricePerUnitPaise'] as int,
        stockBase: j['stockBase'] as int,
      );
}

class LocalSaleLine {
  final int itemId;
  final String itemName;
  final String baseUnit;
  final int qtyBase;
  final int unitPriceSnapshotPaise;
  final int costPriceSnapshotPaise;
  final int lineTotalPaise;

  const LocalSaleLine({
    required this.itemId,
    required this.itemName,
    required this.baseUnit,
    required this.qtyBase,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
    required this.lineTotalPaise,
  });

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'itemName': itemName,
        'baseUnit': baseUnit,
        'qtyBase': qtyBase,
        'unitPriceSnapshotPaise': unitPriceSnapshotPaise,
        'costPriceSnapshotPaise': costPriceSnapshotPaise,
        'lineTotalPaise': lineTotalPaise,
      };

  factory LocalSaleLine.fromJson(Map<String, dynamic> j) => LocalSaleLine(
        itemId: j['itemId'] as int,
        itemName: j['itemName'] as String,
        baseUnit: j['baseUnit'] as String,
        qtyBase: j['qtyBase'] as int,
        unitPriceSnapshotPaise: j['unitPriceSnapshotPaise'] as int,
        costPriceSnapshotPaise: j['costPriceSnapshotPaise'] as int,
        lineTotalPaise: j['lineTotalPaise'] as int,
      );
}

class LocalSale {
  final String id;
  final DateTime createdAt;
  final List<LocalSaleLine> lines;
  final int totalPaise;
  final String paymentMode;
  final bool isReversed;

  const LocalSale({
    required this.id,
    required this.createdAt,
    required this.lines,
    required this.totalPaise,
    required this.paymentMode,
    this.isReversed = false,
  });

  LocalSale copyWith({bool? isReversed}) => LocalSale(
        id: id,
        createdAt: createdAt,
        lines: lines,
        totalPaise: totalPaise,
        paymentMode: paymentMode,
        isReversed: isReversed ?? this.isReversed,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'lines': lines.map((l) => l.toJson()).toList(),
        'totalPaise': totalPaise,
        'paymentMode': paymentMode,
        'isReversed': isReversed,
      };

  factory LocalSale.fromJson(Map<String, dynamic> j) => LocalSale(
        id: j['id'] as String,
        createdAt: DateTime.parse(j['createdAt'] as String),
        lines: (j['lines'] as List)
            .map((e) => LocalSaleLine.fromJson(e as Map<String, dynamic>))
            .toList(),
        totalPaise: j['totalPaise'] as int,
        paymentMode: j['paymentMode'] as String,
        isReversed: j['isReversed'] as bool? ?? false,
      );
}

class LocalKhataEntry {
  final String id;
  final String type; // 'credit', 'payment', 'reversal'
  final int amountPaise;
  final DateTime createdAt;
  final String note;

  const LocalKhataEntry({
    required this.id,
    required this.type,
    required this.amountPaise,
    required this.createdAt,
    required this.note,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'amountPaise': amountPaise,
        'createdAt': createdAt.toIso8601String(),
        'note': note,
      };

  factory LocalKhataEntry.fromJson(Map<String, dynamic> j) => LocalKhataEntry(
        id: j['id'] as String,
        type: j['type'] as String,
        amountPaise: j['amountPaise'] as int,
        createdAt: DateTime.parse(j['createdAt'] as String),
        note: j['note'] as String,
      );
}

class LocalCustomer {
  final int id;
  final String name;
  final String phone;
  final String language;
  String? promisedBadge;
  final List<LocalKhataEntry> entries;

  LocalCustomer({
    required this.id,
    required this.name,
    required this.phone,
    required this.language,
    this.promisedBadge,
    required this.entries,
  });

  int get pendingBalancePaise {
    var bal = 0;
    for (final e in entries) {
      if (e.type == 'credit') bal += e.amountPaise;
      if (e.type == 'payment') bal -= e.amountPaise;
    }
    return bal;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'language': language,
        'promisedBadge': promisedBadge,
        'entries': entries.map((e) => e.toJson()).toList(),
      };

  factory LocalCustomer.fromJson(Map<String, dynamic> j) => LocalCustomer(
        id: j['id'] as int,
        name: j['name'] as String,
        phone: j['phone'] as String,
        language: j['language'] as String,
        promisedBadge: j['promisedBadge'] as String?,
        entries: (j['entries'] as List)
            .map((e) => LocalKhataEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class LocalDb {
  static const _itemsKey = 'shopsaathi_items_v1';
  static const _salesKey = 'shopsaathi_sales_v1';
  static const _customersKey = 'shopsaathi_customers_v1';

  Future<List<LocalItem>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_itemsKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => LocalItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveItems(List<LocalItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_itemsKey, jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  Future<List<LocalSale>> loadSales() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_salesKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => LocalSale.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveSales(List<LocalSale> sales) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_salesKey, jsonEncode(sales.map((e) => e.toJson()).toList()));
  }

  Future<List<LocalCustomer>> loadCustomers() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_customersKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => LocalCustomer.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveCustomers(List<LocalCustomer> customers) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_customersKey, jsonEncode(customers.map((e) => e.toJson()).toList()));
  }
}
