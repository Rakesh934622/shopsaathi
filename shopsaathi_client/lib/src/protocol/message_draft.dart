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

abstract class MessageDraft implements _i1.SerializableModel {
  MessageDraft._({
    this.id,
    required this.shopId,
    this.customerId,
    this.supplierName,
    required this.kind,
    required this.text,
    required this.language,
    required this.status,
    required this.createdAt,
    this.approvedAt,
    this.sentAt,
  });

  factory MessageDraft({
    int? id,
    required int shopId,
    int? customerId,
    String? supplierName,
    required String kind,
    required String text,
    required String language,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  }) = _MessageDraftImpl;

  factory MessageDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return MessageDraft(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      customerId: jsonSerialization['customerId'] as int?,
      supplierName: jsonSerialization['supplierName'] as String?,
      kind: jsonSerialization['kind'] as String,
      text: jsonSerialization['text'] as String,
      language: jsonSerialization['language'] as String,
      status: jsonSerialization['status'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      approvedAt: jsonSerialization['approvedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['approvedAt']),
      sentAt: jsonSerialization['sentAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  int? customerId;

  String? supplierName;

  String kind;

  String text;

  String language;

  String status;

  DateTime createdAt;

  DateTime? approvedAt;

  DateTime? sentAt;

  /// Returns a shallow copy of this [MessageDraft]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  MessageDraft copyWith({
    int? id,
    int? shopId,
    int? customerId,
    String? supplierName,
    String? kind,
    String? text,
    String? language,
    String? status,
    DateTime? createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      if (supplierName != null) 'supplierName': supplierName,
      'kind': kind,
      'text': text,
      'language': language,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (approvedAt != null) 'approvedAt': approvedAt?.toJson(),
      if (sentAt != null) 'sentAt': sentAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MessageDraftImpl extends MessageDraft {
  _MessageDraftImpl({
    int? id,
    required int shopId,
    int? customerId,
    String? supplierName,
    required String kind,
    required String text,
    required String language,
    required String status,
    required DateTime createdAt,
    DateTime? approvedAt,
    DateTime? sentAt,
  }) : super._(
          id: id,
          shopId: shopId,
          customerId: customerId,
          supplierName: supplierName,
          kind: kind,
          text: text,
          language: language,
          status: status,
          createdAt: createdAt,
          approvedAt: approvedAt,
          sentAt: sentAt,
        );

  /// Returns a shallow copy of this [MessageDraft]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  MessageDraft copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? customerId = _Undefined,
    Object? supplierName = _Undefined,
    String? kind,
    String? text,
    String? language,
    String? status,
    DateTime? createdAt,
    Object? approvedAt = _Undefined,
    Object? sentAt = _Undefined,
  }) {
    return MessageDraft(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      customerId: customerId is int? ? customerId : this.customerId,
      supplierName: supplierName is String? ? supplierName : this.supplierName,
      kind: kind ?? this.kind,
      text: text ?? this.text,
      language: language ?? this.language,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      approvedAt: approvedAt is DateTime? ? approvedAt : this.approvedAt,
      sentAt: sentAt is DateTime? ? sentAt : this.sentAt,
    );
  }
}
