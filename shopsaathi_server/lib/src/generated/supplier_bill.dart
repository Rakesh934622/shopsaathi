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

abstract class SupplierBill
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  SupplierBill._({
    this.id,
    required this.shopId,
    this.supplierName,
    required this.imageUrl,
    required this.ocrJson,
    required this.status,
    required this.createdAt,
    this.confirmedAt,
  });

  factory SupplierBill({
    int? id,
    required int shopId,
    String? supplierName,
    required String imageUrl,
    required String ocrJson,
    required String status,
    required DateTime createdAt,
    DateTime? confirmedAt,
  }) = _SupplierBillImpl;

  factory SupplierBill.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupplierBill(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      supplierName: jsonSerialization['supplierName'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String,
      ocrJson: jsonSerialization['ocrJson'] as String,
      status: jsonSerialization['status'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt']),
    );
  }

  static final t = SupplierBillTable();

  static const db = SupplierBillRepository._();

  @override
  int? id;

  int shopId;

  String? supplierName;

  String imageUrl;

  String ocrJson;

  String status;

  DateTime createdAt;

  DateTime? confirmedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [SupplierBill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupplierBill copyWith({
    int? id,
    int? shopId,
    String? supplierName,
    String? imageUrl,
    String? ocrJson,
    String? status,
    DateTime? createdAt,
    DateTime? confirmedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (supplierName != null) 'supplierName': supplierName,
      'imageUrl': imageUrl,
      'ocrJson': ocrJson,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (supplierName != null) 'supplierName': supplierName,
      'imageUrl': imageUrl,
      'ocrJson': ocrJson,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
    };
  }

  static SupplierBillInclude include() {
    return SupplierBillInclude._();
  }

  static SupplierBillIncludeList includeList({
    _i1.WhereExpressionBuilder<SupplierBillTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SupplierBillTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupplierBillTable>? orderByList,
    SupplierBillInclude? include,
  }) {
    return SupplierBillIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SupplierBill.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(SupplierBill.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupplierBillImpl extends SupplierBill {
  _SupplierBillImpl({
    int? id,
    required int shopId,
    String? supplierName,
    required String imageUrl,
    required String ocrJson,
    required String status,
    required DateTime createdAt,
    DateTime? confirmedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          supplierName: supplierName,
          imageUrl: imageUrl,
          ocrJson: ocrJson,
          status: status,
          createdAt: createdAt,
          confirmedAt: confirmedAt,
        );

  /// Returns a shallow copy of this [SupplierBill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupplierBill copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? supplierName = _Undefined,
    String? imageUrl,
    String? ocrJson,
    String? status,
    DateTime? createdAt,
    Object? confirmedAt = _Undefined,
  }) {
    return SupplierBill(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      supplierName: supplierName is String? ? supplierName : this.supplierName,
      imageUrl: imageUrl ?? this.imageUrl,
      ocrJson: ocrJson ?? this.ocrJson,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt is DateTime? ? confirmedAt : this.confirmedAt,
    );
  }
}

class SupplierBillTable extends _i1.Table<int?> {
  SupplierBillTable({super.tableRelation}) : super(tableName: 'supplier_bill') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    supplierName = _i1.ColumnString(
      'supplierName',
      this,
    );
    imageUrl = _i1.ColumnString(
      'imageUrl',
      this,
    );
    ocrJson = _i1.ColumnString(
      'ocrJson',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    confirmedAt = _i1.ColumnDateTime(
      'confirmedAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnString supplierName;

  late final _i1.ColumnString imageUrl;

  late final _i1.ColumnString ocrJson;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime confirmedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        supplierName,
        imageUrl,
        ocrJson,
        status,
        createdAt,
        confirmedAt,
      ];
}

class SupplierBillInclude extends _i1.IncludeObject {
  SupplierBillInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => SupplierBill.t;
}

class SupplierBillIncludeList extends _i1.IncludeList {
  SupplierBillIncludeList._({
    _i1.WhereExpressionBuilder<SupplierBillTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SupplierBill.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => SupplierBill.t;
}

class SupplierBillRepository {
  const SupplierBillRepository._();

  /// Returns a list of [SupplierBill]s matching the given query parameters.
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
  Future<List<SupplierBill>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupplierBillTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<SupplierBillTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupplierBillTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<SupplierBill>(
      where: where?.call(SupplierBill.t),
      orderBy: orderBy?.call(SupplierBill.t),
      orderByList: orderByList?.call(SupplierBill.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [SupplierBill] matching the given query parameters.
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
  Future<SupplierBill?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupplierBillTable>? where,
    int? offset,
    _i1.OrderByBuilder<SupplierBillTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<SupplierBillTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<SupplierBill>(
      where: where?.call(SupplierBill.t),
      orderBy: orderBy?.call(SupplierBill.t),
      orderByList: orderByList?.call(SupplierBill.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [SupplierBill] by its [id] or null if no such row exists.
  Future<SupplierBill?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<SupplierBill>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [SupplierBill]s in the list and returns the inserted rows.
  ///
  /// The returned [SupplierBill]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<SupplierBill>> insert(
    _i1.Session session,
    List<SupplierBill> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<SupplierBill>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [SupplierBill] and returns the inserted row.
  ///
  /// The returned [SupplierBill] will have its `id` field set.
  Future<SupplierBill> insertRow(
    _i1.Session session,
    SupplierBill row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<SupplierBill>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [SupplierBill]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<SupplierBill>> update(
    _i1.Session session,
    List<SupplierBill> rows, {
    _i1.ColumnSelections<SupplierBillTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<SupplierBill>(
      rows,
      columns: columns?.call(SupplierBill.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SupplierBill]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SupplierBill> updateRow(
    _i1.Session session,
    SupplierBill row, {
    _i1.ColumnSelections<SupplierBillTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<SupplierBill>(
      row,
      columns: columns?.call(SupplierBill.t),
      transaction: transaction,
    );
  }

  /// Deletes all [SupplierBill]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<SupplierBill>> delete(
    _i1.Session session,
    List<SupplierBill> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<SupplierBill>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [SupplierBill].
  Future<SupplierBill> deleteRow(
    _i1.Session session,
    SupplierBill row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SupplierBill>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<SupplierBill>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<SupplierBillTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<SupplierBill>(
      where: where(SupplierBill.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<SupplierBillTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<SupplierBill>(
      where: where?.call(SupplierBill.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
