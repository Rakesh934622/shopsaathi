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

abstract class SaleLine
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  SaleLine._({
    this.id,
    required this.saleId,
    required this.itemId,
    required this.qtyBase,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
    required this.lineTotalPaise,
  });

  factory SaleLine({
    int? id,
    required int saleId,
    required int itemId,
    required int qtyBase,
    required int unitPriceSnapshotPaise,
    required int costPriceSnapshotPaise,
    required int lineTotalPaise,
  }) = _SaleLineImpl;

  factory SaleLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return SaleLine(
      id: jsonSerialization['id'] as int?,
      saleId: jsonSerialization['saleId'] as int,
      itemId: jsonSerialization['itemId'] as int,
      qtyBase: jsonSerialization['qtyBase'] as int,
      unitPriceSnapshotPaise:
          jsonSerialization['unitPriceSnapshotPaise'] as int,
      costPriceSnapshotPaise:
          jsonSerialization['costPriceSnapshotPaise'] as int,
      lineTotalPaise: jsonSerialization['lineTotalPaise'] as int,
    );
  }

  static final t = SaleLineTable();

  static const db = SaleLineRepository._();

  @override
  int? id;

  int saleId;

  int itemId;

  int qtyBase;

  int unitPriceSnapshotPaise;

  int costPriceSnapshotPaise;

  int lineTotalPaise;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [SaleLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SaleLine copyWith({
    int? id,
    int? saleId,
    int? itemId,
    int? qtyBase,
    int? unitPriceSnapshotPaise,
    int? costPriceSnapshotPaise,
    int? lineTotalPaise,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'saleId': saleId,
      'itemId': itemId,
      'qtyBase': qtyBase,
      'unitPriceSnapshotPaise': unitPriceSnapshotPaise,
      'costPriceSnapshotPaise': costPriceSnapshotPaise,
      'lineTotalPaise': lineTotalPaise,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'saleId': saleId,
      'itemId': itemId,
      'qtyBase': qtyBase,
      'unitPriceSnapshotPaise': unitPriceSnapshotPaise,
      'costPriceSnapshotPaise': costPriceSnapshotPaise,
      'lineTotalPaise': lineTotalPaise,
    };
  }

  static SaleLineInclude include() {
    return SaleLineInclude._();
  }

  static SaleLineIncludeList includeList({
    _i1.WhereExpressionBuilder<SaleLineTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SaleLineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SaleLineTable>? orderByList,
    SaleLineInclude? include,
  }) {
    return SaleLineIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SaleLine.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SaleLine.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SaleLineImpl extends SaleLine {
  _SaleLineImpl({
    int? id,
    required int saleId,
    required int itemId,
    required int qtyBase,
    required int unitPriceSnapshotPaise,
    required int costPriceSnapshotPaise,
    required int lineTotalPaise,
  }) : super._(
          id: id,
          saleId: saleId,
          itemId: itemId,
          qtyBase: qtyBase,
          unitPriceSnapshotPaise: unitPriceSnapshotPaise,
          costPriceSnapshotPaise: costPriceSnapshotPaise,
          lineTotalPaise: lineTotalPaise,
        );

  /// Returns a shallow copy of this [SaleLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SaleLine copyWith({
    Object? id = _Undefined,
    int? saleId,
    int? itemId,
    int? qtyBase,
    int? unitPriceSnapshotPaise,
    int? costPriceSnapshotPaise,
    int? lineTotalPaise,
  }) {
    return SaleLine(
      id: id is int? ? id : this.id,
      saleId: saleId ?? this.saleId,
      itemId: itemId ?? this.itemId,
      qtyBase: qtyBase ?? this.qtyBase,
      unitPriceSnapshotPaise:
          unitPriceSnapshotPaise ?? this.unitPriceSnapshotPaise,
      costPriceSnapshotPaise:
          costPriceSnapshotPaise ?? this.costPriceSnapshotPaise,
      lineTotalPaise: lineTotalPaise ?? this.lineTotalPaise,
    );
  }
}

class SaleLineTable extends _i1.Table<int?> {
  SaleLineTable({super.tableRelation}) : super(tableName: 'sale_line') {
    saleId = _i1.ColumnInt(
      'saleId',
      this,
    );
    itemId = _i1.ColumnInt(
      'itemId',
      this,
    );
    qtyBase = _i1.ColumnInt(
      'qtyBase',
      this,
    );
    unitPriceSnapshotPaise = _i1.ColumnInt(
      'unitPriceSnapshotPaise',
      this,
    );
    costPriceSnapshotPaise = _i1.ColumnInt(
      'costPriceSnapshotPaise',
      this,
    );
    lineTotalPaise = _i1.ColumnInt(
      'lineTotalPaise',
      this,
    );
  }

  late final _i1.ColumnInt saleId;

  late final _i1.ColumnInt itemId;

  late final _i1.ColumnInt qtyBase;

  late final _i1.ColumnInt unitPriceSnapshotPaise;

  late final _i1.ColumnInt costPriceSnapshotPaise;

  late final _i1.ColumnInt lineTotalPaise;

  @override
  List<_i1.Column> get columns => [
        id,
        saleId,
        itemId,
        qtyBase,
        unitPriceSnapshotPaise,
        costPriceSnapshotPaise,
        lineTotalPaise,
      ];
}

class SaleLineInclude extends _i1.IncludeObject {
  SaleLineInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SaleLine.t;
}

class SaleLineIncludeList extends _i1.IncludeList {
  SaleLineIncludeList._({
    _i1.WhereExpressionBuilder<SaleLineTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SaleLine.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SaleLine.t;
}

class SaleLineRepository {
  const SaleLineRepository._();

  /// Returns a list of [SaleLine]s matching the given query parameters.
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
  Future<List<SaleLine>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SaleLineTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SaleLineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SaleLineTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SaleLine>(
      where: where?.call(SaleLine.t),
      orderBy: orderBy?.call(SaleLine.t),
      orderByList: orderByList?.call(SaleLine.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SaleLine] matching the given query parameters.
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
  Future<SaleLine?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SaleLineTable>? where,
    int? offset,
    _i1.OrderByBuilder<SaleLineTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SaleLineTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SaleLine>(
      where: where?.call(SaleLine.t),
      orderBy: orderBy?.call(SaleLine.t),
      orderByList: orderByList?.call(SaleLine.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SaleLine] by its [id] or null if no such row exists.
  Future<SaleLine?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SaleLine>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SaleLine]s in the list and returns the inserted rows.
  ///
  /// The returned [SaleLine]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SaleLine>> insert(
    _i1.Session session,
    List<SaleLine> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SaleLine>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SaleLine] and returns the inserted row.
  ///
  /// The returned [SaleLine] will have its `id` field set.
  Future<SaleLine> insertRow(
    _i1.Session session,
    SaleLine row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SaleLine>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SaleLine]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SaleLine>> update(
    _i1.Session session,
    List<SaleLine> rows, {
    _i1.ColumnSelections<SaleLineTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SaleLine>(
      rows,
      columns: columns?.call(SaleLine.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SaleLine]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SaleLine> updateRow(
    _i1.Session session,
    SaleLine row, {
    _i1.ColumnSelections<SaleLineTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SaleLine>(
      row,
      columns: columns?.call(SaleLine.t),
      transaction: transaction,
    );
  }

  /// Deletes all [SaleLine]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SaleLine>> delete(
    _i1.Session session,
    List<SaleLine> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SaleLine>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SaleLine].
  Future<SaleLine> deleteRow(
    _i1.Session session,
    SaleLine row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SaleLine>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SaleLine>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SaleLineTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SaleLine>(
      where: where(SaleLine.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SaleLineTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SaleLine>(
      where: where?.call(SaleLine.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
