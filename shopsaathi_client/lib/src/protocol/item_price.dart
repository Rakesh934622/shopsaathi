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

abstract class ItemPrice implements _i1.SerializableModel {
  ItemPrice._({
    this.id,
    required this.itemId,
    required this.sellPricePerUnitPaise,
    required this.costPricePerUnitPaise,
    required this.effectiveFrom,
    required this.createdBy,
  });

  factory ItemPrice({
    int? id,
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required DateTime effectiveFrom,
    required String createdBy,
  }) = _ItemPriceImpl;

  factory ItemPrice.fromJson(Map<String, dynamic> jsonSerialization) {
    return ItemPrice(
      id: jsonSerialization['id'] as int?,
      itemId: jsonSerialization['itemId'] as int,
      sellPricePerUnitPaise: jsonSerialization['sellPricePerUnitPaise'] as int,
      costPricePerUnitPaise: jsonSerialization['costPricePerUnitPaise'] as int,
      effectiveFrom: _i1.DateTimeJsonExtension.fromJson(
          jsonSerialization['effectiveFrom']),
      createdBy: jsonSerialization['createdBy'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int itemId;

  int sellPricePerUnitPaise;

  int costPricePerUnitPaise;

  DateTime effectiveFrom;

  String createdBy;

  /// Returns a shallow copy of this [ItemPrice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ItemPrice copyWith({
    int? id,
    int? itemId,
    int? sellPricePerUnitPaise,
    int? costPricePerUnitPaise,
    DateTime? effectiveFrom,
    String? createdBy,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'itemId': itemId,
      'sellPricePerUnitPaise': sellPricePerUnitPaise,
      'costPricePerUnitPaise': costPricePerUnitPaise,
      'effectiveFrom': effectiveFrom.toJson(),
      'createdBy': createdBy,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemPriceImpl extends ItemPrice {
  _ItemPriceImpl({
    int? id,
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required DateTime effectiveFrom,
    required String createdBy,
  }) : super._(
          id: id,
          itemId: itemId,
          sellPricePerUnitPaise: sellPricePerUnitPaise,
          costPricePerUnitPaise: costPricePerUnitPaise,
          effectiveFrom: effectiveFrom,
          createdBy: createdBy,
        );

  /// Returns a shallow copy of this [ItemPrice]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ItemPrice copyWith({
    Object? id = _Undefined,
    int? itemId,
    int? sellPricePerUnitPaise,
    int? costPricePerUnitPaise,
    DateTime? effectiveFrom,
    String? createdBy,
  }) {
    return ItemPrice(
      id: id is int? ? id : this.id,
      itemId: itemId ?? this.itemId,
      sellPricePerUnitPaise:
          sellPricePerUnitPaise ?? this.sellPricePerUnitPaise,
      costPricePerUnitPaise:
          costPricePerUnitPaise ?? this.costPricePerUnitPaise,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}
