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

abstract class WhatsAppInbound
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  WhatsAppInbound._({
    this.id,
    required this.shopId,
    this.customerId,
    required this.fromPhone,
    required this.rawText,
    this.parsedPromiseDate,
    required this.intent,
    required this.confidence,
    bool? reviewed,
    required this.receivedAt,
  }) : reviewed = reviewed ?? false;

  factory WhatsAppInbound({
    int? id,
    required int shopId,
    int? customerId,
    required String fromPhone,
    required String rawText,
    DateTime? parsedPromiseDate,
    required String intent,
    required double confidence,
    bool? reviewed,
    required DateTime receivedAt,
  }) = _WhatsAppInboundImpl;

  factory WhatsAppInbound.fromJson(Map<String, dynamic> jsonSerialization) {
    return WhatsAppInbound(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      customerId: jsonSerialization['customerId'] as int?,
      fromPhone: jsonSerialization['fromPhone'] as String,
      rawText: jsonSerialization['rawText'] as String,
      parsedPromiseDate: jsonSerialization['parsedPromiseDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['parsedPromiseDate']),
      intent: jsonSerialization['intent'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      reviewed: jsonSerialization['reviewed'] as bool,
      receivedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['receivedAt']),
    );
  }

  static final t = WhatsAppInboundTable();

  static const db = WhatsAppInboundRepository._();

  @override
  int? id;

  int shopId;

  int? customerId;

  String fromPhone;

  String rawText;

  DateTime? parsedPromiseDate;

  String intent;

  double confidence;

  bool reviewed;

  DateTime receivedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [WhatsAppInbound]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  WhatsAppInbound copyWith({
    int? id,
    int? shopId,
    int? customerId,
    String? fromPhone,
    String? rawText,
    DateTime? parsedPromiseDate,
    String? intent,
    double? confidence,
    bool? reviewed,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      'fromPhone': fromPhone,
      'rawText': rawText,
      if (parsedPromiseDate != null)
        'parsedPromiseDate': parsedPromiseDate?.toJson(),
      'intent': intent,
      'confidence': confidence,
      'reviewed': reviewed,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      'fromPhone': fromPhone,
      'rawText': rawText,
      if (parsedPromiseDate != null)
        'parsedPromiseDate': parsedPromiseDate?.toJson(),
      'intent': intent,
      'confidence': confidence,
      'reviewed': reviewed,
      'receivedAt': receivedAt.toJson(),
    };
  }

  static WhatsAppInboundInclude include() {
    return WhatsAppInboundInclude._();
  }

  static WhatsAppInboundIncludeList includeList({
    _i1.WhereExpressionBuilder<WhatsAppInboundTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WhatsAppInboundTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WhatsAppInboundTable>? orderByList,
    WhatsAppInboundInclude? include,
  }) {
    return WhatsAppInboundIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(WhatsAppInbound.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(WhatsAppInbound.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WhatsAppInboundImpl extends WhatsAppInbound {
  _WhatsAppInboundImpl({
    int? id,
    required int shopId,
    int? customerId,
    required String fromPhone,
    required String rawText,
    DateTime? parsedPromiseDate,
    required String intent,
    required double confidence,
    bool? reviewed,
    required DateTime receivedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          customerId: customerId,
          fromPhone: fromPhone,
          rawText: rawText,
          parsedPromiseDate: parsedPromiseDate,
          intent: intent,
          confidence: confidence,
          reviewed: reviewed,
          receivedAt: receivedAt,
        );

  /// Returns a shallow copy of this [WhatsAppInbound]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  WhatsAppInbound copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? customerId = _Undefined,
    String? fromPhone,
    String? rawText,
    Object? parsedPromiseDate = _Undefined,
    String? intent,
    double? confidence,
    bool? reviewed,
    DateTime? receivedAt,
  }) {
    return WhatsAppInbound(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      customerId: customerId is int? ? customerId : this.customerId,
      fromPhone: fromPhone ?? this.fromPhone,
      rawText: rawText ?? this.rawText,
      parsedPromiseDate: parsedPromiseDate is DateTime?
          ? parsedPromiseDate
          : this.parsedPromiseDate,
      intent: intent ?? this.intent,
      confidence: confidence ?? this.confidence,
      reviewed: reviewed ?? this.reviewed,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

class WhatsAppInboundTable extends _i1.Table<int?> {
  WhatsAppInboundTable({super.tableRelation})
      : super(tableName: 'whatsapp_inbound') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    customerId = _i1.ColumnInt(
      'customerId',
      this,
    );
    fromPhone = _i1.ColumnString(
      'fromPhone',
      this,
    );
    rawText = _i1.ColumnString(
      'rawText',
      this,
    );
    parsedPromiseDate = _i1.ColumnDateTime(
      'parsedPromiseDate',
      this,
    );
    intent = _i1.ColumnString(
      'intent',
      this,
    );
    confidence = _i1.ColumnDouble(
      'confidence',
      this,
    );
    reviewed = _i1.ColumnBool(
      'reviewed',
      this,
      hasDefault: true,
    );
    receivedAt = _i1.ColumnDateTime(
      'receivedAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnInt customerId;

  late final _i1.ColumnString fromPhone;

  late final _i1.ColumnString rawText;

  late final _i1.ColumnDateTime parsedPromiseDate;

  late final _i1.ColumnString intent;

  late final _i1.ColumnDouble confidence;

  late final _i1.ColumnBool reviewed;

  late final _i1.ColumnDateTime receivedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        customerId,
        fromPhone,
        rawText,
        parsedPromiseDate,
        intent,
        confidence,
        reviewed,
        receivedAt,
      ];
}

class WhatsAppInboundInclude extends _i1.IncludeObject {
  WhatsAppInboundInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => WhatsAppInbound.t;
}

class WhatsAppInboundIncludeList extends _i1.IncludeList {
  WhatsAppInboundIncludeList._({
    _i1.WhereExpressionBuilder<WhatsAppInboundTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(WhatsAppInbound.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => WhatsAppInbound.t;
}

class WhatsAppInboundRepository {
  const WhatsAppInboundRepository._();

  /// Returns a list of [WhatsAppInbound]s matching the given query parameters.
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
  Future<List<WhatsAppInbound>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WhatsAppInboundTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<WhatsAppInboundTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WhatsAppInboundTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<WhatsAppInbound>(
      where: where?.call(WhatsAppInbound.t),
      orderBy: orderBy?.call(WhatsAppInbound.t),
      orderByList: orderByList?.call(WhatsAppInbound.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [WhatsAppInbound] matching the given query parameters.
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
  Future<WhatsAppInbound?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WhatsAppInboundTable>? where,
    int? offset,
    _i1.OrderByBuilder<WhatsAppInboundTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<WhatsAppInboundTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<WhatsAppInbound>(
      where: where?.call(WhatsAppInbound.t),
      orderBy: orderBy?.call(WhatsAppInbound.t),
      orderByList: orderByList?.call(WhatsAppInbound.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [WhatsAppInbound] by its [id] or null if no such row exists.
  Future<WhatsAppInbound?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<WhatsAppInbound>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [WhatsAppInbound]s in the list and returns the inserted rows.
  ///
  /// The returned [WhatsAppInbound]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<WhatsAppInbound>> insert(
    _i1.Session session,
    List<WhatsAppInbound> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<WhatsAppInbound>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [WhatsAppInbound] and returns the inserted row.
  ///
  /// The returned [WhatsAppInbound] will have its `id` field set.
  Future<WhatsAppInbound> insertRow(
    _i1.Session session,
    WhatsAppInbound row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<WhatsAppInbound>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [WhatsAppInbound]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<WhatsAppInbound>> update(
    _i1.Session session,
    List<WhatsAppInbound> rows, {
    _i1.ColumnSelections<WhatsAppInboundTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<WhatsAppInbound>(
      rows,
      columns: columns?.call(WhatsAppInbound.t),
      transaction: transaction,
    );
  }

  /// Updates a single [WhatsAppInbound]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<WhatsAppInbound> updateRow(
    _i1.Session session,
    WhatsAppInbound row, {
    _i1.ColumnSelections<WhatsAppInboundTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<WhatsAppInbound>(
      row,
      columns: columns?.call(WhatsAppInbound.t),
      transaction: transaction,
    );
  }

  /// Deletes all [WhatsAppInbound]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<WhatsAppInbound>> delete(
    _i1.Session session,
    List<WhatsAppInbound> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<WhatsAppInbound>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [WhatsAppInbound].
  Future<WhatsAppInbound> deleteRow(
    _i1.Session session,
    WhatsAppInbound row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<WhatsAppInbound>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<WhatsAppInbound>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<WhatsAppInboundTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<WhatsAppInbound>(
      where: where(WhatsAppInbound.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<WhatsAppInboundTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<WhatsAppInbound>(
      where: where?.call(WhatsAppInbound.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
