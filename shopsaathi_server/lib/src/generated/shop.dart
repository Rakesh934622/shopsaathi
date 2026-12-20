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

abstract class Shop implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Shop._({
    this.id,
    required this.name,
    required this.ownerName,
    String? language,
    String? timezone,
    required this.createdAt,
  })  : language = language ?? 'te',
        timezone = timezone ?? 'Asia/Kolkata';

  factory Shop({
    int? id,
    required String name,
    required String ownerName,
    String? language,
    String? timezone,
    required DateTime createdAt,
  }) = _ShopImpl;

  factory Shop.fromJson(Map<String, dynamic> jsonSerialization) {
    return Shop(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      ownerName: jsonSerialization['ownerName'] as String,
      language: jsonSerialization['language'] as String,
      timezone: jsonSerialization['timezone'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ShopTable();

  static const db = ShopRepository._();

  @override
  int? id;

  String name;

  String ownerName;

  String language;

  String timezone;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Shop]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Shop copyWith({
    int? id,
    String? name,
    String? ownerName,
    String? language,
    String? timezone,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'ownerName': ownerName,
      'language': language,
      'timezone': timezone,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'ownerName': ownerName,
      'language': language,
      'timezone': timezone,
      'createdAt': createdAt.toJson(),
    };
  }

  static ShopInclude include() {
    return ShopInclude._();
  }

  static ShopIncludeList includeList({
    _i1.WhereExpressionBuilder<ShopTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ShopTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShopTable>? orderByList,
    ShopInclude? include,
  }) {
    return ShopIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Shop.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Shop.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ShopImpl extends Shop {
  _ShopImpl({
    int? id,
    required String name,
    required String ownerName,
    String? language,
    String? timezone,
    required DateTime createdAt,
  }) : super._(
          id: id,
          name: name,
          ownerName: ownerName,
          language: language,
          timezone: timezone,
          createdAt: createdAt,
        );

  /// Returns a shallow copy of this [Shop]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Shop copyWith({
    Object? id = _Undefined,
    String? name,
    String? ownerName,
    String? language,
    String? timezone,
    DateTime? createdAt,
  }) {
    return Shop(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      ownerName: ownerName ?? this.ownerName,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ShopTable extends _i1.Table<int?> {
  ShopTable({super.tableRelation}) : super(tableName: 'shop') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    ownerName = _i1.ColumnString(
      'ownerName',
      this,
    );
    language = _i1.ColumnString(
      'language',
      this,
      hasDefault: true,
    );
    timezone = _i1.ColumnString(
      'timezone',
      this,
      hasDefault: true,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final _i1.ColumnString name;

  late final _i1.ColumnString ownerName;

  late final _i1.ColumnString language;

  late final _i1.ColumnString timezone;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        ownerName,
        language,
        timezone,
        createdAt,
      ];
}

class ShopInclude extends _i1.IncludeObject {
  ShopInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Shop.t;
}

class ShopIncludeList extends _i1.IncludeList {
  ShopIncludeList._({
    _i1.WhereExpressionBuilder<ShopTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Shop.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Shop.t;
}

class ShopRepository {
  const ShopRepository._();

  /// Returns a list of [Shop]s matching the given query parameters.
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
  Future<List<Shop>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ShopTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ShopTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShopTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Shop>(
      where: where?.call(Shop.t),
      orderBy: orderBy?.call(Shop.t),
      orderByList: orderByList?.call(Shop.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Shop] matching the given query parameters.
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
  Future<Shop?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ShopTable>? where,
    int? offset,
    _i1.OrderByBuilder<ShopTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ShopTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Shop>(
      where: where?.call(Shop.t),
      orderBy: orderBy?.call(Shop.t),
      orderByList: orderByList?.call(Shop.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Shop] by its [id] or null if no such row exists.
  Future<Shop?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Shop>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Shop]s in the list and returns the inserted rows.
  ///
  /// The returned [Shop]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Shop>> insert(
    _i1.Session session,
    List<Shop> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Shop>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Shop] and returns the inserted row.
  ///
  /// The returned [Shop] will have its `id` field set.
  Future<Shop> insertRow(
    _i1.Session session,
    Shop row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Shop>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Shop]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Shop>> update(
    _i1.Session session,
    List<Shop> rows, {
    _i1.ColumnSelections<ShopTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Shop>(
      rows,
      columns: columns?.call(Shop.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Shop]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Shop> updateRow(
    _i1.Session session,
    Shop row, {
    _i1.ColumnSelections<ShopTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Shop>(
      row,
      columns: columns?.call(Shop.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Shop]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Shop>> delete(
    _i1.Session session,
    List<Shop> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Shop>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Shop].
  Future<Shop> deleteRow(
    _i1.Session session,
    Shop row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Shop>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Shop>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ShopTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Shop>(
      where: where(Shop.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ShopTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Shop>(
      where: where?.call(Shop.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
