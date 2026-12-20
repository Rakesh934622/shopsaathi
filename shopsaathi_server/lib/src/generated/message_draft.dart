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

abstract class MessageDraft
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  MessageDraft._({
    this.id,
    required this.shopId,
    this.customerId,
    this.supplierName,
    required this.kind,
    required this.text,
    required this.language,
    required this.status,
    required this.createdAt,
    this.approvedAt,
    this.sentAt,
  });

  factory MessageDraft({
    int? id,
    required int shopId,
    int? customerId,
    String? supplierName,
    required String kind,
    required String text,
    required String language,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  }) = _MessageDraftImpl;

  factory MessageDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return MessageDraft(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      customerId: jsonSerialization['customerId'] as int?,
      supplierName: jsonSerialization['supplierName'] as String?,
      kind: jsonSerialization['kind'] as String,
      text: jsonSerialization['text'] as String,
      language: jsonSerialization['language'] as String,
      status: jsonSerialization['status'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      approvedAt: jsonSerialization['approvedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['approvedAt']),
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  static final t = MessageDraftTable();

  static const db = MessageDraftRepository._();

  @override
  int? id;

  int shopId;

  int? customerId;

  String? supplierName;

  String kind;

  String text;

  String language;

  String status;

  DateTime createdAt;

  DateTime? approvedAt;

  DateTime? sentAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [MessageDraft]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MessageDraft copyWith({
    int? id,
    int? shopId,
    int? customerId,
    String? supplierName,
    String? kind,
    String? text,
    String? language,
    String? status,
    DateTime? createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      if (supplierName != null) 'supplierName': supplierName,
      'kind': kind,
      'text': text,
      'language': language,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (approvedAt != null) 'approvedAt': approvedAt?.toJson(),
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      if (supplierName != null) 'supplierName': supplierName,
      'kind': kind,
      'text': text,
      'language': language,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (approvedAt != null) 'approvedAt': approvedAt?.toJson(),
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
    };
  }

  static MessageDraftInclude include() {
    return MessageDraftInclude._();
  }

  static MessageDraftIncludeList includeList({
    _i1.WhereExpressionBuilder<MessageDraftTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MessageDraftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MessageDraftTable>? orderByList,
    MessageDraftInclude? include,
  }) {
    return MessageDraftIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MessageDraft.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(MessageDraft.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MessageDraftImpl extends MessageDraft {
  _MessageDraftImpl({
    int? id,
    required int shopId,
    int? customerId,
    String? supplierName,
    required String kind,
    required String text,
    required String language,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  }) : super._(
          id: id,
          shopId: shopId,
          customerId: customerId,
          supplierName: supplierName,
          kind: kind,
          text: text,
          language: language,
          status: status,
          createdAt: createdAt,
          approvedAt: approvedAt,
          sentAt: sentAt,
        );

  /// Returns a shallow copy of this [MessageDraft]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MessageDraft copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? customerId = _Undefined,
    Object? supplierName = _Undefined,
    String? kind,
    String? text,
    String? language,
    String? status,
    DateTime? createdAt,
    Object? approvedAt = _Undefined,
    Object? sentAt = _Undefined,
  }) {
    return MessageDraft(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      customerId: customerId is int? ? customerId : this.customerId,
      supplierName: supplierName is String? ? supplierName : this.supplierName,
      kind: kind ?? this.kind,
      text: text ?? this.text,
      language: language ?? this.language,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      approvedAt: approvedAt is DateTime? ? approvedAt : this.approvedAt,
      sentAt: sentAt is DateTime? ? sentAt : this.sentAt,
    );
  }
}

class MessageDraftTable extends _i1.Table<int?> {
  MessageDraftTable({super.tableRelation}) : super(tableName: 'message_draft') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    customerId = _i1.ColumnInt(
      'customerId',
      this,
    );
    supplierName = _i1.ColumnString(
      'supplierName',
      this,
    );
    kind = _i1.ColumnString(
      'kind',
      this,
    );
    text = _i1.ColumnString(
      'text',
      this,
    );
    language = _i1.ColumnString(
      'language',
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
    approvedAt = _i1.ColumnDateTime(
      'approvedAt',
      this,
    );
    sentAt = _i1.ColumnDateTime(
      'sentAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnInt customerId;

  late final _i1.ColumnString supplierName;

  late final _i1.ColumnString kind;

  late final _i1.ColumnString text;

  late final _i1.ColumnString language;

  late final _i1.ColumnString status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime approvedAt;

  late final _i1.ColumnDateTime sentAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        customerId,
        supplierName,
        kind,
        text,
        language,
        status,
        createdAt,
        approvedAt,
        sentAt,
      ];
}

class MessageDraftInclude extends _i1.IncludeObject {
  MessageDraftInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => MessageDraft.t;
}

class MessageDraftIncludeList extends _i1.IncludeList {
  MessageDraftIncludeList._({
    _i1.WhereExpressionBuilder<MessageDraftTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MessageDraft.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => MessageDraft.t;
}

class MessageDraftRepository {
  const MessageDraftRepository._();

  /// Returns a list of [MessageDraft]s matching the given query parameters.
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
  Future<List<MessageDraft>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MessageDraftTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MessageDraftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MessageDraftTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<MessageDraft>(
      where: where?.call(MessageDraft.t),
      orderBy: orderBy?.call(MessageDraft.t),
      orderByList: orderByList?.call(MessageDraft.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [MessageDraft] matching the given query parameters.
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
  Future<MessageDraft?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MessageDraftTable>? where,
    int? offset,
    _i1.OrderByBuilder<MessageDraftTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MessageDraftTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<MessageDraft>(
      where: where?.call(MessageDraft.t),
      orderBy: orderBy?.call(MessageDraft.t),
      orderByList: orderByList?.call(MessageDraft.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [MessageDraft] by its [id] or null if no such row exists.
  Future<MessageDraft?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<MessageDraft>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [MessageDraft]s in the list and returns the inserted rows.
  ///
  /// The returned [MessageDraft]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<MessageDraft>> insert(
    _i1.Session session,
    List<MessageDraft> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<MessageDraft>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [MessageDraft] and returns the inserted row.
  ///
  /// The returned [MessageDraft] will have its `id` field set.
  Future<MessageDraft> insertRow(
    _i1.Session session,
    MessageDraft row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<MessageDraft>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [MessageDraft]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<MessageDraft>> update(
    _i1.Session session,
    List<MessageDraft> rows, {
    _i1.ColumnSelections<MessageDraftTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<MessageDraft>(
      rows,
      columns: columns?.call(MessageDraft.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MessageDraft]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MessageDraft> updateRow(
    _i1.Session session,
    MessageDraft row, {
    _i1.ColumnSelections<MessageDraftTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<MessageDraft>(
      row,
      columns: columns?.call(MessageDraft.t),
      transaction: transaction,
    );
  }

  /// Deletes all [MessageDraft]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<MessageDraft>> delete(
    _i1.Session session,
    List<MessageDraft> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<MessageDraft>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [MessageDraft].
  Future<MessageDraft> deleteRow(
    _i1.Session session,
    MessageDraft row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MessageDraft>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<MessageDraft>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MessageDraftTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<MessageDraft>(
      where: where(MessageDraft.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MessageDraftTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<MessageDraft>(
      where: where?.call(MessageDraft.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
