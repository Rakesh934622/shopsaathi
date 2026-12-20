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

abstract class SyncOp implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  String clientOpId;

  String opType;

  String payloadJson;

  DateTime appliedAt;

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
