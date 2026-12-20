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

abstract class SupplierBill implements _i1.SerializableModel {
  SupplierBill._({
    this.id,
    required this.shopId,
    this.supplierName,
    required this.imageUrl,
    required this.ocrJson,
    required this.status,
    required this.createdAt,
    this.confirmedAt,
  });

  factory SupplierBill({
    int? id,
    required int shopId,
    String? supplierName,
    required String imageUrl,
    required String ocrJson,
    required String status,
    required DateTime createdAt,
    DateTime? confirmedAt,
  }) = _SupplierBillImpl;

  factory SupplierBill.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupplierBill(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      supplierName: jsonSerialization['supplierName'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String,
      ocrJson: jsonSerialization['ocrJson'] as String,
      status: jsonSerialization['status'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  String? supplierName;

  String imageUrl;

  String ocrJson;

  String status;

  DateTime createdAt;

  DateTime? confirmedAt;

  /// Returns a shallow copy of this [SupplierBill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  SupplierBill copyWith({
    int? id,
    int? shopId,
    String? supplierName,
    String? imageUrl,
    String? ocrJson,
    String? status,
    DateTime? createdAt,
    DateTime? confirmedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (supplierName != null) 'supplierName': supplierName,
      'imageUrl': imageUrl,
      'ocrJson': ocrJson,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupplierBillImpl extends SupplierBill {
  _SupplierBillImpl({
    int? id,
    required int shopId,
    String? supplierName,
    required String imageUrl,
    required String ocrJson,
    required String status,
    required DateTime createdAt,
    DateTime? confirmedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          supplierName: supplierName,
          imageUrl: imageUrl,
          ocrJson: ocrJson,
          status: status,
          createdAt: createdAt,
          confirmedAt: confirmedAt,
        );

  /// Returns a shallow copy of this [SupplierBill]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  SupplierBill copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? supplierName = _Undefined,
    String? imageUrl,
    String? ocrJson,
    String? status,
    DateTime? createdAt,
    Object? confirmedAt = _Undefined,
  }) {
    return SupplierBill(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      supplierName: supplierName is String? ? supplierName : this.supplierName,
      imageUrl: imageUrl ?? this.imageUrl,
      ocrJson: ocrJson ?? this.ocrJson,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt is DateTime? ? confirmedAt : this.confirmedAt,
    );
  }
}
