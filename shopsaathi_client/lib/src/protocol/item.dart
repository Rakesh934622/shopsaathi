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

abstract class Item implements _i1.SerializableModel {
  Item._({
    this.id,
    required this.shopId,
    required this.nameEn,
    required this.nameTe,
    required this.nameHi,
    required this.aliases,
    required this.baseUnit,
    required this.lowStockThresholdBase,
    bool? archived,
    required this.updatedAt,
  }) : archived = archived ?? false;

  factory Item({
    int? id,
    required int shopId,
    required String nameEn,
    required String nameTe,
    required String nameHi,
    required List<String> aliases,
    required String baseUnit,
    required int lowStockThresholdBase,
    bool? archived,
    required DateTime updatedAt,
  }) = _ItemImpl;

  factory Item.fromJson(Map<String, dynamic> jsonSerialization) {
    return Item(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      nameEn: jsonSerialization['nameEn'] as String,
      nameTe: jsonSerialization['nameTe'] as String,
      nameHi: jsonSerialization['nameHi'] as String,
      aliases: (jsonSerialization['aliases'] as List)
          .map((e) => e as String)
          .toList(),
      baseUnit: jsonSerialization['baseUnit'] as String,
      lowStockThresholdBase: jsonSerialization['lowStockThresholdBase'] as int,
      archived: jsonSerialization['archived'] as bool,
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  String nameEn;

  String nameTe;

  String nameHi;

  List<String> aliases;

  String baseUnit;

  int lowStockThresholdBase;

  bool archived;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Item copyWith({
    int? id,
    int? shopId,
    String? nameEn,
    String? nameTe,
    String? nameHi,
    List<String>? aliases,
    String? baseUnit,
    int? lowStockThresholdBase,
    bool? archived,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      'nameEn': nameEn,
      'nameTe': nameTe,
      'nameHi': nameHi,
      'aliases': aliases.toJson(),
      'baseUnit': baseUnit,
      'lowStockThresholdBase': lowStockThresholdBase,
      'archived': archived,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ItemImpl extends Item {
  _ItemImpl({
    int? id,
    required int shopId,
    required String nameEn,
    required String nameTe,
    required String nameHi,
    required List<String> aliases,
    required String baseUnit,
    required int lowStockThresholdBase,
    bool? archived,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          nameEn: nameEn,
          nameTe: nameTe,
          nameHi: nameHi,
          aliases: aliases,
          baseUnit: baseUnit,
          lowStockThresholdBase: lowStockThresholdBase,
          archived: archived,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Item]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Item copyWith({
    Object? id = _Undefined,
    int? shopId,
    String? nameEn,
    String? nameTe,
    String? nameHi,
    List<String>? aliases,
    String? baseUnit,
    int? lowStockThresholdBase,
    bool? archived,
    DateTime? updatedAt,
  }) {
    return Item(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      nameEn: nameEn ?? this.nameEn,
      nameTe: nameTe ?? this.nameTe,
      nameHi: nameHi ?? this.nameHi,
      aliases: aliases ?? this.aliases.map((e0) => e0).toList(),
      baseUnit: baseUnit ?? this.baseUnit,
      lowStockThresholdBase:
          lowStockThresholdBase ?? this.lowStockThresholdBase,
      archived: archived ?? this.archived,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
