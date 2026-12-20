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

abstract class Customer
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Customer._({
    this.id,
    required this.shopId,
    required this.name,
    required this.phone,
    this.nickname,
    this.locality,
    String? language,
    this.promisedDate,
    this.promisedText,
    bool? optedOut,
    this.lastRemindedAt,
    required this.createdAt,
  })  : language = language ?? 'te',
        optedOut = optedOut ?? false;

  factory Customer({
    int? id,
    required int shopId,
    required String name,
    required String phone,
    String? nickname,
    String? locality,
    String? language,
    DateTime? promisedDate,
    String? promisedText,
    bool? optedOut,
    DateTime? lastRemindedAt,
    required DateTime createdAt,
  }) = _CustomerImpl;

  factory Customer.fromJson(Map<String, dynamic> jsonSerialization) {
    return Customer(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      nickname: jsonSerialization['nickname'] as String?,
      locality: jsonSerialization['locality'] as String?,
      language: jsonSerialization['language'] as String,
      promisedDate: jsonSerialization['promisedDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['promisedDate']),
      promisedText: jsonSerialization['promisedText'] as String?,
      optedOut: jsonSerialization['optedOut'] as bool,
      lastRemindedAt: jsonSerialization['lastRemindedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastRemindedAt']),
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CustomerTable();

  static const db = CustomerRepository._();

  @override
  int? id;

  int shopId;

  String name;

  String phone;

  String? nickname;

  String? locality;

  String language;

  DateTime? promisedDate;

  String? promisedText;

  bool optedOut;

  DateTime? lastRemindedAt;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Customer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Customer copyWith({
    int? id,
    int? shopId,
    String? name,
    String? phone,
    String? nickname,
    String? locality,
    String? language,
    DateTime? promisedDate,
    String? promisedText,
    bool? optedOut,
    DateTime? lastRemindedAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'name': name,
      'phone': phone,
      if (nickname != null) 'nickname': nickname,
      if (locality != null) 'locality': locality,
      'language': language,
      if (promisedDate != null) 'promisedDate': promisedDate?.toJson(),
      if (promisedText != null) 'promisedText': promisedText,
      'optedOut': optedOut,
      if (lastRemindedAt != null) 'lastRemindedAt': lastRemindedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'name': name,
      'phone': phone,
      if (nickname != null) 'nickname': nickname,
      if (locality != null) 'locality': locality,
      'language': language,
      if (promisedDate != null) 'promisedDate': promisedDate?.toJson(),
      if (promisedText != null) 'promisedText': promisedText,
      'optedOut': optedOut,
      if (lastRemindedAt != null) 'lastRemindedAt': lastRemindedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static CustomerInclude include() {
    return CustomerInclude._();
  }

  static CustomerIncludeList includeList({
    _i1.WhereExpressionBuilder<CustomerTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CustomerTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CustomerTable>? orderByList,
    CustomerInclude? include,
  }) {
    return CustomerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Customer.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Customer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CustomerImpl extends Customer {
  _CustomerImpl({
    int? id,
    required int shopId,
    required String name,
    required String phone,
    String? nickname,
    String? locality,
    String? language,
    DateTime? promisedDate,
    String? promisedText,
    bool? optedOut,
    DateTime? lastRemindedAt,
    required DateTime createdAt,
  }) : super._(
          id: id,
          shopId: shopId,
          name: name,
          phone: phone,
          nickname: nickname,
          locality: locality,
          language: language,
          promisedDate: promisedDate,
          promisedText: promisedText,
          optedOut: optedOut,
          lastRemindedAt: lastRemindedAt,
          createdAt: createdAt,
        );

  /// Returns a shallow copy of this [Customer]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Customer copyWith({
    Object? id = _Undefined,
    int? shopId,
    String? name,
    String? phone,
    Object? nickname = _Undefined,
    Object? locality = _Undefined,
    String? language,
    Object? promisedDate = _Undefined,
    Object? promisedText = _Undefined,
    bool? optedOut,
    Object? lastRemindedAt = _Undefined,
    DateTime? createdAt,
  }) {
    return Customer(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      nickname: nickname is String? ? nickname : this.nickname,
      locality: locality is String? ? locality : this.locality,
      language: language ?? this.language,
      promisedDate:
          promisedDate is DateTime? ? promisedDate : this.promisedDate,
      promisedText: promisedText is String? ? promisedText : this.promisedText,
      optedOut: optedOut ?? this.optedOut,
      lastRemindedAt:
          lastRemindedAt is DateTime? ? lastRemindedAt : this.lastRemindedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CustomerTable extends _i1.Table<int?> {
  CustomerTable({super.tableRelation}) : super(tableName: 'customer') {
    shopId = _i1.ColumnInt(
      'shopId',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
      this,
    );
    nickname = _i1.ColumnString(
      'nickname',
      this,
    );
    locality = _i1.ColumnString(
      'locality',
      this,
    );
    language = _i1.ColumnString(
      'language',
      this,
      hasDefault: true,
    );
    promisedDate = _i1.ColumnDateTime(
      'promisedDate',
      this,
    );
    promisedText = _i1.ColumnString(
      'promisedText',
      this,
    );
    optedOut = _i1.ColumnBool(
      'optedOut',
      this,
      hasDefault: true,
    );
    lastRemindedAt = _i1.ColumnDateTime(
      'lastRemindedAt',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final _i1.ColumnInt shopId;

  late final _i1.ColumnString name;

  late final _i1.ColumnString phone;

  late final _i1.ColumnString nickname;

  late final _i1.ColumnString locality;

  late final _i1.ColumnString language;

  late final _i1.ColumnDateTime promisedDate;

  late final _i1.ColumnString promisedText;

  late final _i1.ColumnBool optedOut;

  late final _i1.ColumnDateTime lastRemindedAt;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
        id,
        shopId,
        name,
        phone,
        nickname,
        locality,
        language,
        promisedDate,
        promisedText,
        optedOut,
        lastRemindedAt,
        createdAt,
      ];
}

class CustomerInclude extends _i1.IncludeObject {
  CustomerInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Customer.t;
}

class CustomerIncludeList extends _i1.IncludeList {
  CustomerIncludeList._({
    _i1.WhereExpressionBuilder<CustomerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Customer.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Customer.t;
}

class CustomerRepository {
  const CustomerRepository._();

  /// Returns a list of [Customer]s matching the given query parameters.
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
  Future<List<Customer>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CustomerTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CustomerTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CustomerTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Customer>(
      where: where?.call(Customer.t),
      orderBy: orderBy?.call(Customer.t),
      orderByList: orderByList?.call(Customer.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Customer] matching the given query parameters.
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
  Future<Customer?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CustomerTable>? where,
    int? offset,
    _i1.OrderByBuilder<CustomerTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CustomerTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Customer>(
      where: where?.call(Customer.t),
      orderBy: orderBy?.call(Customer.t),
      orderByList: orderByList?.call(Customer.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Customer] by its [id] or null if no such row exists.
  Future<Customer?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Customer>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Customer]s in the list and returns the inserted rows.
  ///
  /// The returned [Customer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Customer>> insert(
    _i1.Session session,
    List<Customer> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Customer>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Customer] and returns the inserted row.
  ///
  /// The returned [Customer] will have its `id` field set.
  Future<Customer> insertRow(
    _i1.Session session,
    Customer row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Customer>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Customer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Customer>> update(
    _i1.Session session,
    List<Customer> rows, {
    _i1.ColumnSelections<CustomerTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Customer>(
      rows,
      columns: columns?.call(Customer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Customer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Customer> updateRow(
    _i1.Session session,
    Customer row, {
    _i1.ColumnSelections<CustomerTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Customer>(
      row,
      columns: columns?.call(Customer.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Customer]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Customer>> delete(
    _i1.Session session,
    List<Customer> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Customer>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Customer].
  Future<Customer> deleteRow(
    _i1.Session session,
    Customer row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Customer>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Customer>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<CustomerTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Customer>(
      where: where(Customer.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CustomerTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Customer>(
      where: where?.call(Customer.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
