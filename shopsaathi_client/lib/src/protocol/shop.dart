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

abstract class Shop implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String ownerName;

  String language;

  String timezone;

  DateTime createdAt;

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
