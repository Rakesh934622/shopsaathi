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

abstract class KhataEntry
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  KhataEntry._({
    this.id,
    required this.shopId,
    required this.customerId,
    required this.type,
    required this.amountPaise,
    this.refSaleId,
    this.reversedEntryId,
    this.note,
    required this.createdAt,
    this.clientOpId,
  });

  factory KhataEntry({
    int? id,
    required int shopId,
    required int customerId,
    required String type,
    required int amountPaise,
    int? refSaleId,
    int? reversedEntryId,
    String? note,
    required DateTime createdAt,
    String? clientOpId,
  }) = _KhataEntryImpl;

  factory KhataEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return KhataEntry(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      customerId: jsonSerialization['customerId'] as int,
      type: jsonSerialization['type'] as String,
      amountPaise: jsonSerialization['amountPaise'] as int,
      refSaleId: jsonSerialization['refSaleId'] as int?,
      reversedEntryId: jsonSerialization['reversedEntryId'] as int?,
      note: jsonSerialization['note'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      clientOpId: jsonSerialization['clientOpId'] as String?,
    );
  }

  static final t = KhataEntryTable();

  static const db = KhataEntryRepository._();

  @override
  int? id;

  int shopId;

  int customerId;

  String type;

  int amountPaise;

  int? refSaleId;

  int? reversedEntryId;

  String? note;

  DateTime createdAt;

  String? clientOpId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [KhataEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  KhataEntry copyWith({
    int? id,
    int? shopId,
    int? customerId,
    String? type,
    int? amountPaise,
    int? refSaleId,
    int? reversedEntryId,
    String? note,
    DateTime? createdAt,
    String? clientOpId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'customerId': customerId,
      'type': type,
      'amountPaise': amountPaise,
      if (refSaleId != null) 'refSaleId': refSaleId,
      if (reversedEntryId != null) 'reversedEntryId': reversedEntryId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      if (clientOpId != null) 'clientOpId': clientOpId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'customerId': customerId,
      'type': type,
      'amountPaise': amountPaise,
      if (refSaleId != null) 'refSaleId': refSaleId,
      if (reversedEntryId != null) 'reversedEntryId': reversedEntryId,
      if (note != null) 'note': note,
      'createdAt': createdAt.toJson(),
      if (clientOpId != null) 'clientOpId': clientOpId,
    };
  }

  static KhataEntryInclude include() {
    return KhataEntryInclude._();
  }

  static KhataEntryIncludeList includeList({
    _i1.WhereExpressionBuilder<KhataEntryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KhataEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KhataEntryTable>? orderByList,
    KhataEntryInclude? include,
  }) {
    return KhataEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(KhataEntry.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(KhataEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KhataEntryImpl extends KhataEntry {
  _KhataEntryImpl({
    int? id,
    required int shopId,
    required int customerId,
    required String type,
    required int amountPaise,
    int? refSaleId,
    int? reversedEntryId,
    String? note,
    required DateTime createdAt,
    String? clientOpId,
  }) : super._(
          id: id,
          shopId: shopId,
          customerId: customerId,
          type: type,
          amountPaise: amountPaise,
          refSaleId: refSaleId,
          reversedEntryId: reversedEntryId,
          note: note,
          createdAt: createdAt,
          clientOpId: clientOpId,
        );

  /// Returns a shallow copy of this [KhataEntry]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  KhataEntry copyWith({
    Object? id = _Undefined,
    int? shopId,
    int? customerId,
    String? type,
    int? amountPaise,
    Object? refSaleId = _Undefined,
    Object? reversedEntryId = _Undefined,
    Object? note = _Undefined,
    DateTime? createdAt,
    Object? clientOpId = _Undefined,
  }) {
    return KhataEntry(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      customerId: customerId ?? this.customerId,
      type: type ?? this.type,
      amountPaise: amountPaise ?? this.amountPaise,
      refSaleId: refSaleId is int? ? refSaleId : this.refSaleId,
      reversedEntryId:
          reversedEntryId is int? ? reversedEntryId : this.reversedEntryId,
      note: note is String? ? note : this.note,
      createdAt: createdAt ?? this.createdAt,
      clientOpId: clientOpId is String? ? clientOpId : this.clientOpId,
    );
  }
}

class KhataEntryTable extends _i1.Table<int?> {
  KhataEntryTable({super.tableRelation}) : super(tableName: 'khata_entry') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    customerId = _i1.ColumnInt(
      'customerId',
      this,
    );
    type = _i1.ColumnString(
      'type',
      this,
    );
    amountPaise = _i1.ColumnInt(
      'amountPaise',
      this,
    );
    refSaleId = _i1.ColumnInt(
      'refSaleId',
      this,
    );
    reversedEntryId = _i1.ColumnInt(
      'reversedEntryId',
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
    clientOpId = _i1.ColumnString(
      'clientOpId',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnInt customerId;

  late final _i1.ColumnString type;

  late final _i1.ColumnInt amountPaise;

  late final _i1.ColumnInt refSaleId;

  late final _i1.ColumnInt reversedEntryId;

  late final _i1.ColumnString note;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnString clientOpId;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        customerId,
        type,
        amountPaise,
        refSaleId,
        reversedEntryId,
        note,
        createdAt,
        clientOpId,
      ];
}

class KhataEntryInclude extends _i1.IncludeObject {
  KhataEntryInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => KhataEntry.t;
}

class KhataEntryIncludeList extends _i1.IncludeList {
  KhataEntryIncludeList._({
    _i1.WhereExpressionBuilder<KhataEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(KhataEntry.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => KhataEntry.t;
}

class KhataEntryRepository {
  const KhataEntryRepository._();

  /// Returns a list of [KhataEntry]s matching the given query parameters.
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
  Future<List<KhataEntry>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<KhataEntryTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<KhataEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KhataEntryTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<KhataEntry>(
      where: where?.call(KhataEntry.t),
      orderBy: orderBy?.call(KhataEntry.t),
      orderByList: orderByList?.call(KhataEntry.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [KhataEntry] matching the given query parameters.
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
  Future<KhataEntry?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<KhataEntryTable>? where,
    int? offset,
    _i1.OrderByBuilder<KhataEntryTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<KhataEntryTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<KhataEntry>(
      where: where?.call(KhataEntry.t),
      orderBy: orderBy?.call(KhataEntry.t),
      orderByList: orderByList?.call(KhataEntry.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [KhataEntry] by its [id] or null if no such row exists.
  Future<KhataEntry?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<KhataEntry>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [KhataEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [KhataEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<KhataEntry>> insert(
    _i1.Session session,
    List<KhataEntry> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<KhataEntry>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [KhataEntry] and returns the inserted row.
  ///
  /// The returned [KhataEntry] will have its `id` field set.
  Future<KhataEntry> insertRow(
    _i1.Session session,
    KhataEntry row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<KhataEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [KhataEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<KhataEntry>> update(
    _i1.Session session,
    List<KhataEntry> rows, {
    _i1.ColumnSelections<KhataEntryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<KhataEntry>(
      rows,
      columns: columns?.call(KhataEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [KhataEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<KhataEntry> updateRow(
    _i1.Session session,
    KhataEntry row, {
    _i1.ColumnSelections<KhataEntryTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<KhataEntry>(
      row,
      columns: columns?.call(KhataEntry.t),
      transaction: transaction,
    );
  }

  /// Deletes all [KhataEntry]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<KhataEntry>> delete(
    _i1.Session session,
    List<KhataEntry> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<KhataEntry>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [KhataEntry].
  Future<KhataEntry> deleteRow(
    _i1.Session session,
    KhataEntry row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<KhataEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<KhataEntry>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<KhataEntryTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<KhataEntry>(
      where: where(KhataEntry.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<KhataEntryTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<KhataEntry>(
      where: where?.call(KhataEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
