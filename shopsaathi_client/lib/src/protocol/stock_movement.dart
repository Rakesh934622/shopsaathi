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

abstract class StockMovement implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  int itemId;

  int deltaBase;

  String reason;

  int? refId;

  String? note;

  DateTime createdAt;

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
