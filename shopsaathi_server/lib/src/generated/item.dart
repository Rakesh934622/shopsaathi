/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;

abstract class Item implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Item._({
    this.id,
    required this.shopId,
    required this.nameEn,
    required this.nameTe,
    required this.nameHi,
    required this.aliases,
    required this.baseUnit,
    required this.lowStockThresholdBase,
    bool? archived,
    required this.updatedAt,
  }) : archived = archived ?? false;

  factory Item({
    int? id,
    required int shopId,
    required String nameEn,
    required String nameTe,
    required String nameHi,
    required List<String> aliases,
    required String baseUnit,
    required int lowStockThresholdBase,
    bool? archived,
    required DateTime updatedAt,
  }) = _ItemImpl;

  factory Item.fromJson(Map<String, dynamic> jsonSerialization) {
    return Item(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      nameEn: jsonSerialization['nameEn'] as String,
      nameTe: jsonSerialization['nameTe'] as String,
      nameHi: jsonSerialization['nameHi'] as String,
      aliases: (jsonSerialization['aliases'] as List)
          .map((e) => e as String)
          .toList(),
      baseUnit: jsonSerialization['baseUnit'] as String,
      lowStockThresholdBase: jsonSerialization['lowStockThresholdBase'] as int,
      archived: jsonSerialization['archived'] as bool,
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ItemTable();

  static const db = ItemRepository._();

  @override
  int? id;

  int shopId;

  String nameEn;

  String nameTe;

  String nameHi;

  List<String> aliases;

  String baseUnit;

  int lowStockThresholdBase;

  bool archived;

  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Item copyWith({
    int? id,
    int? shopId,
    String? nameEn,
    String? nameTe,
    String? nameHi,
    List<String>? aliases,
    String? baseUnit,
    int? lowStockThresholdBase,
    bool? archived,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'nameEn': nameEn,
      'nameTe': nameTe,
      'nameHi': nameHi,
      'aliases': aliases.toJson(),
      'baseUnit': baseUnit,
      'lowStockThresholdBase': lowStockThresholdBase,
      'archived': archived,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'nameEn': nameEn,
      'nameTe': nameTe,
      'nameHi': nameHi,
      'aliases': aliases.toJson(),
      'baseUnit': baseUnit,
      'lowStockThresholdBase': lowStockThresholdBase,
      'archived': archived,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ItemInclude include() {
    return ItemInclude._();
  }

  static ItemIncludeList includeList({
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    ItemInclude? include,
  }) {
    return ItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Item.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Item.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemImpl extends Item {
  _ItemImpl({
    int? id,
    required int shopId,
    required String nameEn,
    required String nameTe,
    required String nameHi,
    required List<String> aliases,
    required String baseUnit,
    required int lowStockThresholdBase,
    bool? archived,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          nameEn: nameEn,
          nameTe: nameTe,
          nameHi: nameHi,
          aliases: aliases,
          baseUnit: baseUnit,
          lowStockThresholdBase: lowStockThresholdBase,
          archived: archived,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Item copyWith({
    Object? id = _Undefined,
    int? shopId,
    String? nameEn,
    String? nameTe,
    String? nameHi,
    List<String>? aliases,
    String? baseUnit,
    int? lowStockThresholdBase,
    bool? archived,
    DateTime? updatedAt,
  }) {
    return Item(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      nameEn: nameEn ?? this.nameEn,
      nameTe: nameTe ?? this.nameTe,
      nameHi: nameHi ?? this.nameHi,
      aliases: aliases ?? this.aliases.map((e0) => e0).toList(),
      baseUnit: baseUnit ?? this.baseUnit,
      lowStockThresholdBase:
          lowStockThresholdBase ?? this.lowStockThresholdBase,
      archived: archived ?? this.archived,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ItemTable extends _i1.Table<int?> {
  ItemTable({super.tableRelation}) : super(tableName: 'item') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    nameEn = _i1.ColumnString(
      'nameEn',
      this,
    );
    nameTe = _i1.ColumnString(
      'nameTe',
      this,
    );
    nameHi = _i1.ColumnString(
      'nameHi',
      this,
    );
    aliases = _i1.ColumnSerializable(
      'aliases',
      this,
    );
    baseUnit = _i1.ColumnString(
      'baseUnit',
      this,
    );
    lowStockThresholdBase = _i1.ColumnInt(
      'lowStockThresholdBase',
      this,
    );
    archived = _i1.ColumnBool(
      'archived',
      this,
      hasDefault: true,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnString nameEn;

  late final _i1.ColumnString nameTe;

  late final _i1.ColumnString nameHi;

  late final _i1.ColumnSerializable aliases;

  late final _i1.ColumnString baseUnit;

  late final _i1.ColumnInt lowStockThresholdBase;

  late final _i1.ColumnBool archived;

  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        nameEn,
        nameTe,
        nameHi,
        aliases,
        baseUnit,
        lowStockThresholdBase,
        archived,
        updatedAt,
      ];
}

class ItemInclude extends _i1.IncludeObject {
  ItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Item.t;
}

class ItemIncludeList extends _i1.IncludeList {
  ItemIncludeList._({
    _i1.WhereExpressionBuilder<ItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Item.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Item.t;
}

class ItemRepository {
  const ItemRepository._();

  /// Returns a list of [Item]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Item>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Item>(
      where: where?.call(Item.t),
      orderBy: orderBy?.call(Item.t),
      orderByList: orderByList?.call(Item.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Item] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Item?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<ItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Item>(
      where: where?.call(Item.t),
      orderBy: orderBy?.call(Item.t),
      orderByList: orderByList?.call(Item.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Item] by its [id] or null if no such row exists.
  Future<Item?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Item>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Item]s in the list and returns the inserted rows.
  ///
  /// The returned [Item]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Item>> insert(
    _i1.Session session,
    List<Item> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Item>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Item] and returns the inserted row.
  ///
  /// The returned [Item] will have its `id` field set.
  Future<Item> insertRow(
    _i1.Session session,
    Item row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Item>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Item]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Item>> update(
    _i1.Session session,
    List<Item> rows, {
    _i1.ColumnSelections<ItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Item>(
      rows,
      columns: columns?.call(Item.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Item]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Item> updateRow(
    _i1.Session session,
    Item row, {
    _i1.ColumnSelections<ItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Item>(
      row,
      columns: columns?.call(Item.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Item]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Item>> delete(
    _i1.Session session,
    List<Item> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Item>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Item].
  Future<Item> deleteRow(
    _i1.Session session,
    Item row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Item>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Item>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Item>(
      where: where(Item.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Item>(
      where: where?.call(Item.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
