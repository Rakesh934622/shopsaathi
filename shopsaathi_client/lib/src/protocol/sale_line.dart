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

abstract class SaleLine implements _i1.SerializableModel {
  SaleLine._({
    this.id,
    required this.saleId,
    required this.itemId,
    required this.qtyBase,
    required this.unitPriceSnapshotPaise,
    required this.costPriceSnapshotPaise,
    required this.lineTotalPaise,
  });

  factory SaleLine({
    int? id,
    required int saleId,
    required int itemId,
    required int qtyBase,
    required int unitPriceSnapshotPaise,
    required int costPriceSnapshotPaise,
    required int lineTotalPaise,
  }) = _SaleLineImpl;

  factory SaleLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return SaleLine(
      id: jsonSerialization['id'] as int?,
      saleId: jsonSerialization['saleId'] as int,
      itemId: jsonSerialization['itemId'] as int,
      qtyBase: jsonSerialization['qtyBase'] as int,
      unitPriceSnapshotPaise:
          jsonSerialization['unitPriceSnapshotPaise'] as int,
      costPriceSnapshotPaise:
          jsonSerialization['costPriceSnapshotPaise'] as int,
      lineTotalPaise: jsonSerialization['lineTotalPaise'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int saleId;

  int itemId;

  int qtyBase;

  int unitPriceSnapshotPaise;

  int costPriceSnapshotPaise;

  int lineTotalPaise;

  /// Returns a shallow copy of this [SaleLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SaleLine copyWith({
    int? id,
    int? saleId,
    int? itemId,
    int? qtyBase,
    int? unitPriceSnapshotPaise,
    int? costPriceSnapshotPaise,
    int? lineTotalPaise,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'saleId': saleId,
      'itemId': itemId,
      'qtyBase': qtyBase,
      'unitPriceSnapshotPaise': unitPriceSnapshotPaise,
      'costPriceSnapshotPaise': costPriceSnapshotPaise,
      'lineTotalPaise': lineTotalPaise,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SaleLineImpl extends SaleLine {
  _SaleLineImpl({
    int? id,
    required int saleId,
    required int itemId,
    required int qtyBase,
    required int unitPriceSnapshotPaise,
    required int costPriceSnapshotPaise,
    required int lineTotalPaise,
  }) : super._(
          id: id,
          saleId: saleId,
          itemId: itemId,
          qtyBase: qtyBase,
          unitPriceSnapshotPaise: unitPriceSnapshotPaise,
          costPriceSnapshotPaise: costPriceSnapshotPaise,
          lineTotalPaise: lineTotalPaise,
        );

  /// Returns a shallow copy of this [SaleLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SaleLine copyWith({
    Object? id = _Undefined,
    int? saleId,
    int? itemId,
    int? qtyBase,
    int? unitPriceSnapshotPaise,
    int? costPriceSnapshotPaise,
    int? lineTotalPaise,
  }) {
    return SaleLine(
      id: id is int? ? id : this.id,
      saleId: saleId ?? this.saleId,
      itemId: itemId ?? this.itemId,
      qtyBase: qtyBase ?? this.qtyBase,
      unitPriceSnapshotPaise:
          unitPriceSnapshotPaise ?? this.unitPriceSnapshotPaise,
      costPriceSnapshotPaise:
          costPriceSnapshotPaise ?? this.costPriceSnapshotPaise,
      lineTotalPaise: lineTotalPaise ?? this.lineTotalPaise,
    );
  }
}
