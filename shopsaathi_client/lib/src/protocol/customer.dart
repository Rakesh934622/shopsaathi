/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class Customer implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
