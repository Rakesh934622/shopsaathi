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

abstract class Sale implements _i1.SerializableModel {
  Sale._({
    this.id,
    required this.shopId,
    required this.createdAt,
    required this.source,
    this.customerId,
    required this.paymentMode,
    required this.totalPaise,
    this.reversedBySaleId,
    bool? isReversal,
    this.clientOpId,
  }) : isReversal = isReversal ?? false;

  factory Sale({
    int? id,
    required int shopId,
    required DateTime createdAt,
    required String source,
    int? customerId,
    required String paymentMode,
    required int totalPaise,
    int? reversedBySaleId,
    bool? isReversal,
    String? clientOpId,
  }) = _SaleImpl;

  factory Sale.fromJson(Map<String, dynamic> jsonSerialization) {
    return Sale(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      source: jsonSerialization['source'] as String,
      customerId: jsonSerialization['customerId'] as int?,
      paymentMode: jsonSerialization['paymentMode'] as String,
      totalPaise: jsonSerialization['totalPaise'] as int,
      reversedBySaleId: jsonSerialization['reversedBySaleId'] as int?,
      isReversal: jsonSerialization['isReversal'] as bool,
      clientOpId: jsonSerialization['clientOpId'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  DateTime createdAt;

  String source;

  int? customerId;

  String paymentMode;

  int totalPaise;

  int? reversedBySaleId;

  bool isReversal;

  String? clientOpId;

  /// Returns a shallow copy of this [Sale]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Sale copyWith({
    int? id,
    int? shopId,
    DateTime? createdAt,
    String? source,
    int? customerId,
    String? paymentMode,
    int? totalPaise,
    int? reversedBySaleId,
    bool? isReversal,
    String? clientOpId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'createdAt': createdAt.toJson(),
      'source': source,
      if (customerId != null) 'customerId': customerId,
      'paymentMode': paymentMode,
      'totalPaise': totalPaise,
      if (reversedBySaleId != null) 'reversedBySaleId': reversedBySaleId,
      'isReversal': isReversal,
      if (clientOpId != null) 'clientOpId': clientOpId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SaleImpl extends Sale {
  _SaleImpl({
    int? id,
    required int shopId,
    required DateTime createdAt,
    required String source,
    int? customerId,
    required String paymentMode,
    required int totalPaise,
    int? reversedBySaleId,
    bool? isReversal,
    String? clientOpId,
  }) : super._(
          id: id,
          shopId: shopId,
          createdAt: createdAt,
          source: source,
          customerId: customerId,
          paymentMode: paymentMode,
          totalPaise: totalPaise,
          reversedBySaleId: reversedBySaleId,
          isReversal: isReversal,
          clientOpId: clientOpId,
        );

  /// Returns a shallow copy of this [Sale]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Sale copyWith({
    Object? id = _Undefined,
    int? shopId,
    DateTime? createdAt,
    String? source,
    Object? customerId = _Undefined,
    String? paymentMode,
    int? totalPaise,
    Object? reversedBySaleId = _Undefined,
    bool? isReversal,
    Object? clientOpId = _Undefined,
  }) {
    return Sale(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      createdAt: createdAt ?? this.createdAt,
      source: source ?? this.source,
      customerId: customerId is int? ? customerId : this.customerId,
      paymentMode: paymentMode ?? this.paymentMode,
      totalPaise: totalPaise ?? this.totalPaise,
      reversedBySaleId:
          reversedBySaleId is int? ? reversedBySaleId : this.reversedBySaleId,
      isReversal: isReversal ?? this.isReversal,
      clientOpId: clientOpId is String? ? clientOpId : this.clientOpId,
    );
  }
}
