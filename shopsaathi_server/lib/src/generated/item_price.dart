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

abstract class ItemPrice
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  ItemPrice._({
    this.id,
    required this.itemId,
    required this.sellPricePerUnitPaise,
    required this.costPricePerUnitPaise,
    required this.effectiveFrom,
    required this.createdBy,
  });

  factory ItemPrice({
    int? id,
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required DateTime effectiveFrom,
    required String createdBy,
  }) = _ItemPriceImpl;

  factory ItemPrice.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemPrice(
      id: jsonSerialization['id'] as int?,
      itemId: jsonSerialization['itemId'] as int,
      sellPricePerUnitPaise: jsonSerialization['sellPricePerUnitPaise'] as int,
      costPricePerUnitPaise: jsonSerialization['costPricePerUnitPaise'] as int,
      effectiveFrom: _i1.DateTimeJsonExtension.fromJson(
          jsonSerialization['effectiveFrom']),
      createdBy: jsonSerialization['createdBy'] as String,
    );
  }

  static final t = ItemPriceTable();

  static const db = ItemPriceRepository._();

  @override
  int? id;

  int itemId;

  int sellPricePerUnitPaise;

  int costPricePerUnitPaise;

  DateTime effectiveFrom;

  String createdBy;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [ItemPrice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ItemPrice copyWith({
    int? id,
    int? itemId,
    int? sellPricePerUnitPaise,
    int? costPricePerUnitPaise,
    DateTime? effectiveFrom,
    String? createdBy,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'itemId': itemId,
      'sellPricePerUnitPaise': sellPricePerUnitPaise,
      'costPricePerUnitPaise': costPricePerUnitPaise,
      'effectiveFrom': effectiveFrom.toJson(),
      'createdBy': createdBy,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'itemId': itemId,
      'sellPricePerUnitPaise': sellPricePerUnitPaise,
      'costPricePerUnitPaise': costPricePerUnitPaise,
      'effectiveFrom': effectiveFrom.toJson(),
      'createdBy': createdBy,
    };
  }

  static ItemPriceInclude include() {
    return ItemPriceInclude._();
  }

  static ItemPriceIncludeList includeList({
    _i1.WhereExpressionBuilder<ItemPriceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemPriceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemPriceTable>? orderByList,
    ItemPriceInclude? include,
  }) {
    return ItemPriceIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ItemPrice.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ItemPrice.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemPriceImpl extends ItemPrice {
  _ItemPriceImpl({
    int? id,
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required DateTime effectiveFrom,
    required String createdBy,
  }) : super._(
          id: id,
          itemId: itemId,
          sellPricePerUnitPaise: sellPricePerUnitPaise,
          costPricePerUnitPaise: costPricePerUnitPaise,
          effectiveFrom: effectiveFrom,
          createdBy: createdBy,
        );

  /// Returns a shallow copy of this [ItemPrice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ItemPrice copyWith({
    Object? id = _Undefined,
    int? itemId,
    int? sellPricePerUnitPaise,
    int? costPricePerUnitPaise,
    DateTime? effectiveFrom,
    String? createdBy,
  }) {
    return ItemPrice(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      sellPricePerUnitPaise:
          sellPricePerUnitPaise ?? this.sellPricePerUnitPaise,
      costPricePerUnitPaise:
          costPricePerUnitPaise ?? this.costPricePerUnitPaise,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}

class ItemPriceTable extends _i1.Table<int?> {
  ItemPriceTable({super.tableRelation}) : super(tableName: 'item_price') {
    itemId = _i1.ColumnInt(
      'itemId',
      this,
    );
    sellPricePerUnitPaise = _i1.ColumnInt(
      'sellPricePerUnitPaise',
      this,
    );
    costPricePerUnitPaise = _i1.ColumnInt(
      'costPricePerUnitPaise',
      this,
    );
    effectiveFrom = _i1.ColumnDateTime(
      'effectiveFrom',
      this,
    );
    createdBy = _i1.ColumnString(
      'createdBy',
      this,
    );
  }

  late final _i1.ColumnInt itemId;

  late final _i1.ColumnInt sellPricePerUnitPaise;

  late final _i1.ColumnInt costPricePerUnitPaise;

  late final _i1.ColumnDateTime effectiveFrom;

  late final _i1.ColumnString createdBy;

  @override
  List<_i1.Column> get columns => [
        id,
        itemId,
        sellPricePerUnitPaise,
        costPricePerUnitPaise,
        effectiveFrom,
        createdBy,
      ];
}

class ItemPriceInclude extends _i1.IncludeObject {
  ItemPriceInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ItemPrice.t;
}

class ItemPriceIncludeList extends _i1.IncludeList {
  ItemPriceIncludeList._({
    _i1.WhereExpressionBuilder<ItemPriceTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ItemPrice.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ItemPrice.t;
}

class ItemPriceRepository {
  const ItemPriceRepository._();

  /// Returns a list of [ItemPrice]s matching the given query parameters.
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
  Future<List<ItemPrice>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemPriceTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ItemPriceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemPriceTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ItemPrice>(
      where: where?.call(ItemPrice.t),
      orderBy: orderBy?.call(ItemPrice.t),
      orderByList: orderByList?.call(ItemPrice.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ItemPrice] matching the given query parameters.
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
  Future<ItemPrice?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemPriceTable>? where,
    int? offset,
    _i1.OrderByBuilder<ItemPriceTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ItemPriceTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ItemPrice>(
      where: where?.call(ItemPrice.t),
      orderBy: orderBy?.call(ItemPrice.t),
      orderByList: orderByList?.call(ItemPrice.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ItemPrice] by its [id] or null if no such row exists.
  Future<ItemPrice?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ItemPrice>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ItemPrice]s in the list and returns the inserted rows.
  ///
  /// The returned [ItemPrice]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ItemPrice>> insert(
    _i1.Session session,
    List<ItemPrice> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ItemPrice>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ItemPrice] and returns the inserted row.
  ///
  /// The returned [ItemPrice] will have its `id` field set.
  Future<ItemPrice> insertRow(
    _i1.Session session,
    ItemPrice row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ItemPrice>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ItemPrice]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ItemPrice>> update(
    _i1.Session session,
    List<ItemPrice> rows, {
    _i1.ColumnSelections<ItemPriceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ItemPrice>(
      rows,
      columns: columns?.call(ItemPrice.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ItemPrice]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ItemPrice> updateRow(
    _i1.Session session,
    ItemPrice row, {
    _i1.ColumnSelections<ItemPriceTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ItemPrice>(
      row,
      columns: columns?.call(ItemPrice.t),
      transaction: transaction,
    );
  }

  /// Deletes all [ItemPrice]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ItemPrice>> delete(
    _i1.Session session,
    List<ItemPrice> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ItemPrice>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ItemPrice].
  Future<ItemPrice> deleteRow(
    _i1.Session session,
    ItemPrice row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ItemPrice>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ItemPrice>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ItemPriceTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ItemPrice>(
      where: where(ItemPrice.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ItemPriceTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ItemPrice>(
      where: where?.call(ItemPrice.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
