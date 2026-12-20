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

abstract class StockMovement
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StockMovement._({
    this.id,
    required this.shopId,
    required this.itemId,
    required this.deltaBase,
    required this.reason,
    this.refId,
    this.note,
    required this.createdAt,
  });

  factory StockMovement({
    int? id,
    required int shopId,
    required int itemId,
    required int deltaBase,
    required String reason,
    int? refId,
    String? note,
    required DateTime createdAt,
  }) = _StockMovementImpl;

  factory StockMovement.fromJson(Map<String, dynamic> jsonSerialization) {
    return StockMovement(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      itemId: jsonSerialization['itemId'] as int,
      deltaBase: jsonSerialization['deltaBase'] as int,
      reason: jsonSerialization['reason'] as String,
      refId: jsonSerialization['refId'] as int?,
      note: jsonSerialization['note'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = StockMovementTable();

  static const db = StockMovementRepository._();

  @override
  int? id;

  int shopId;

  int itemId;

  int deltaBase;

  String reason;

  int? refId;

  String? note;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StockMovement]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StockMovement copyWith({
    int? id,
    int? shopId,
    int? itemId,
    int? deltaBase,
    String? reason,
    int? refId,
    String? note,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'itemId': itemId,
      'deltaBase': deltaBase,
      'reason': reason,
      if (refId != null) 'refId': refId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'itemId': itemId,
      'deltaBase': deltaBase,
      'reason': reason,
      if (refId != null) 'refId': refId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
    };
  }

  static StockMovementInclude include() {
    return StockMovementInclude._();
  }

  static StockMovementIncludeList includeList({
    _i1.WhereExpressionBuilder<StockMovementTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockMovementTable>? orderByList,
    StockMovementInclude? include,
  }) {
    return StockMovementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StockMovement.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StockMovement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StockMovementImpl extends StockMovement {
  _StockMovementImpl({
    int? id,
    required int shopId,
    required int itemId,
    required int deltaBase,
    required String reason,
    int? refId,
    String? note,
    required DateTime createdAt,
  }) : super._(
          id: id,
          shopId: shopId,
          itemId: itemId,
          deltaBase: deltaBase,
          reason: reason,
          refId: refId,
          note: note,
          createdAt: createdAt,
        );

  /// Returns a shallow copy of this [StockMovement]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StockMovement copyWith({
    Object? id = _Undefined,
    int? shopId,
    int? itemId,
    int? deltaBase,
    String? reason,
    Object? refId = _Undefined,
    Object? note = _Undefined,
    DateTime? createdAt,
  }) {
    return StockMovement(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      itemId: itemId ?? this.itemId,
      deltaBase: deltaBase ?? this.deltaBase,
      reason: reason ?? this.reason,
      refId: refId is int? ? refId : this.refId,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StockMovementTable extends _i1.Table<int?> {
  StockMovementTable({super.tableRelation})
      : super(tableName: 'stock_movement') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    itemId = _i1.ColumnInt(
      'itemId',
      this,
    );
    deltaBase = _i1.ColumnInt(
      'deltaBase',
      this,
    );
    reason = _i1.ColumnString(
      'reason',
      this,
    );
    refId = _i1.ColumnInt(
      'refId',
      this,
    );
    note = _i1.ColumnString(
      'note',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnInt itemId;

  late final _i1.ColumnInt deltaBase;

  late final _i1.ColumnString reason;

  late final _i1.ColumnInt refId;

  late final _i1.ColumnString note;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        itemId,
        deltaBase,
        reason,
        refId,
        note,
        createdAt,
      ];
}

class StockMovementInclude extends _i1.IncludeObject {
  StockMovementInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => StockMovement.t;
}

class StockMovementIncludeList extends _i1.IncludeList {
  StockMovementIncludeList._({
    _i1.WhereExpressionBuilder<StockMovementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StockMovement.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StockMovement.t;
}

class StockMovementRepository {
  const StockMovementRepository._();

  /// Returns a list of [StockMovement]s matching the given query parameters.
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
  Future<List<StockMovement>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StockMovementTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StockMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockMovementTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<StockMovement>(
      where: where?.call(StockMovement.t),
      orderBy: orderBy?.call(StockMovement.t),
      orderByList: orderByList?.call(StockMovement.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [StockMovement] matching the given query parameters.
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
  Future<StockMovement?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StockMovementTable>? where,
    int? offset,
    _i1.OrderByBuilder<StockMovementTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StockMovementTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<StockMovement>(
      where: where?.call(StockMovement.t),
      orderBy: orderBy?.call(StockMovement.t),
      orderByList: orderByList?.call(StockMovement.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [StockMovement] by its [id] or null if no such row exists.
  Future<StockMovement?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<StockMovement>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [StockMovement]s in the list and returns the inserted rows.
  ///
  /// The returned [StockMovement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<StockMovement>> insert(
    _i1.Session session,
    List<StockMovement> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<StockMovement>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [StockMovement] and returns the inserted row.
  ///
  /// The returned [StockMovement] will have its `id` field set.
  Future<StockMovement> insertRow(
    _i1.Session session,
    StockMovement row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StockMovement>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StockMovement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StockMovement>> update(
    _i1.Session session,
    List<StockMovement> rows, {
    _i1.ColumnSelections<StockMovementTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StockMovement>(
      rows,
      columns: columns?.call(StockMovement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StockMovement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StockMovement> updateRow(
    _i1.Session session,
    StockMovement row, {
    _i1.ColumnSelections<StockMovementTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StockMovement>(
      row,
      columns: columns?.call(StockMovement.t),
      transaction: transaction,
    );
  }

  /// Deletes all [StockMovement]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StockMovement>> delete(
    _i1.Session session,
    List<StockMovement> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StockMovement>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StockMovement].
  Future<StockMovement> deleteRow(
    _i1.Session session,
    StockMovement row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StockMovement>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StockMovement>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<StockMovementTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StockMovement>(
      where: where(StockMovement.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<StockMovementTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StockMovement>(
      where: where?.call(StockMovement.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
