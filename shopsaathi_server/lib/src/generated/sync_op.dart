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

abstract class SyncOp implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  SyncOp._({
    this.id,
    required this.shopId,
    required this.clientOpId,
    required this.opType,
    required this.payloadJson,
    required this.appliedAt,
  });

  factory SyncOp({
    int? id,
    required int shopId,
    required String clientOpId,
    required String opType,
    required String payloadJson,
    required DateTime appliedAt,
  }) = _SyncOpImpl;

  factory SyncOp.fromJson(Map<String, dynamic> jsonSerialization) {
    return SyncOp(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      clientOpId: jsonSerialization['clientOpId'] as String,
      opType: jsonSerialization['opType'] as String,
      payloadJson: jsonSerialization['payloadJson'] as String,
      appliedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['appliedAt']),
    );
  }

  static final t = SyncOpTable();

  static const db = SyncOpRepository._();

  @override
  int? id;

  int shopId;

  String clientOpId;

  String opType;

  String payloadJson;

  DateTime appliedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [SyncOp]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SyncOp copyWith({
    int? id,
    int? shopId,
    String? clientOpId,
    String? opType,
    String? payloadJson,
    DateTime? appliedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'clientOpId': clientOpId,
      'opType': opType,
      'payloadJson': payloadJson,
      'appliedAt': appliedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'clientOpId': clientOpId,
      'opType': opType,
      'payloadJson': payloadJson,
      'appliedAt': appliedAt.toJson(),
    };
  }

  static SyncOpInclude include() {
    return SyncOpInclude._();
  }

  static SyncOpIncludeList includeList({
    _i1.WhereExpressionBuilder<SyncOpTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SyncOpTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SyncOpTable>? orderByList,
    SyncOpInclude? include,
  }) {
    return SyncOpIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SyncOp.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SyncOp.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SyncOpImpl extends SyncOp {
  _SyncOpImpl({
    int? id,
    required int shopId,
    required String clientOpId,
    required String opType,
    required String payloadJson,
    required DateTime appliedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          clientOpId: clientOpId,
          opType: opType,
          payloadJson: payloadJson,
          appliedAt: appliedAt,
        );

  /// Returns a shallow copy of this [SyncOp]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SyncOp copyWith({
    Object? id = _Undefined,
    int? shopId,
    String? clientOpId,
    String? opType,
    String? payloadJson,
    DateTime? appliedAt,
  }) {
    return SyncOp(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      clientOpId: clientOpId ?? this.clientOpId,
      opType: opType ?? this.opType,
      payloadJson: payloadJson ?? this.payloadJson,
      appliedAt: appliedAt ?? this.appliedAt,
    );
  }
}

class SyncOpTable extends _i1.Table<int?> {
  SyncOpTable({super.tableRelation}) : super(tableName: 'sync_op') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    clientOpId = _i1.ColumnString(
      'clientOpId',
      this,
    );
    opType = _i1.ColumnString(
      'opType',
      this,
    );
    payloadJson = _i1.ColumnString(
      'payloadJson',
      this,
    );
    appliedAt = _i1.ColumnDateTime(
      'appliedAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnString clientOpId;

  late final _i1.ColumnString opType;

  late final _i1.ColumnString payloadJson;

  late final _i1.ColumnDateTime appliedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        clientOpId,
        opType,
        payloadJson,
        appliedAt,
      ];
}

class SyncOpInclude extends _i1.IncludeObject {
  SyncOpInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SyncOp.t;
}

class SyncOpIncludeList extends _i1.IncludeList {
  SyncOpIncludeList._({
    _i1.WhereExpressionBuilder<SyncOpTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SyncOp.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SyncOp.t;
}

class SyncOpRepository {
  const SyncOpRepository._();

  /// Returns a list of [SyncOp]s matching the given query parameters.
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
  Future<List<SyncOp>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SyncOpTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SyncOpTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SyncOpTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SyncOp>(
      where: where?.call(SyncOp.t),
      orderBy: orderBy?.call(SyncOp.t),
      orderByList: orderByList?.call(SyncOp.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SyncOp] matching the given query parameters.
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
  Future<SyncOp?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SyncOpTable>? where,
    int? offset,
    _i1.OrderByBuilder<SyncOpTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SyncOpTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SyncOp>(
      where: where?.call(SyncOp.t),
      orderBy: orderBy?.call(SyncOp.t),
      orderByList: orderByList?.call(SyncOp.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SyncOp] by its [id] or null if no such row exists.
  Future<SyncOp?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SyncOp>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SyncOp]s in the list and returns the inserted rows.
  ///
  /// The returned [SyncOp]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SyncOp>> insert(
    _i1.Session session,
    List<SyncOp> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SyncOp>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SyncOp] and returns the inserted row.
  ///
  /// The returned [SyncOp] will have its `id` field set.
  Future<SyncOp> insertRow(
    _i1.Session session,
    SyncOp row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SyncOp>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SyncOp]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SyncOp>> update(
    _i1.Session session,
    List<SyncOp> rows, {
    _i1.ColumnSelections<SyncOpTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SyncOp>(
      rows,
      columns: columns?.call(SyncOp.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SyncOp]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SyncOp> updateRow(
    _i1.Session session,
    SyncOp row, {
    _i1.ColumnSelections<SyncOpTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SyncOp>(
      row,
      columns: columns?.call(SyncOp.t),
      transaction: transaction,
    );
  }

  /// Deletes all [SyncOp]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SyncOp>> delete(
    _i1.Session session,
    List<SyncOp> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SyncOp>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SyncOp].
  Future<SyncOp> deleteRow(
    _i1.Session session,
    SyncOp row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SyncOp>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SyncOp>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SyncOpTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SyncOp>(
      where: where(SyncOp.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SyncOpTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SyncOp>(
      where: where?.call(SyncOp.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
