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

abstract class KhataEntry implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
