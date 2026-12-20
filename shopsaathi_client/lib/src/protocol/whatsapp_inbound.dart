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

abstract class WhatsAppInbound implements _i1.SerializableModel {
  WhatsAppInbound._({
    this.id,
    required this.shopId,
    this.customerId,
    required this.fromPhone,
    required this.rawText,
    this.parsedPromiseDate,
    required this.intent,
    required this.confidence,
    bool? reviewed,
    required this.receivedAt,
  }) : reviewed = reviewed ?? false;

  factory WhatsAppInbound({
    int? id,
    required int shopId,
    int? customerId,
    required String fromPhone,
    required String rawText,
    DateTime? parsedPromiseDate,
    required String intent,
    required double confidence,
    bool? reviewed,
    required DateTime receivedAt,
  }) = _WhatsAppInboundImpl;

  factory WhatsAppInbound.fromJson(Map<String, dynamic> jsonSerialization) {
    return WhatsAppInbound(
      id: jsonSerialization['id'] as int?,
      shopId: jsonSerialization['shopId'] as int,
      customerId: jsonSerialization['customerId'] as int?,
      fromPhone: jsonSerialization['fromPhone'] as String,
      rawText: jsonSerialization['rawText'] as String,
      parsedPromiseDate: jsonSerialization['parsedPromiseDate'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['parsedPromiseDate']),
      intent: jsonSerialization['intent'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      reviewed: jsonSerialization['reviewed'] as bool,
      receivedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['receivedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int shopId;

  int? customerId;

  String fromPhone;

  String rawText;

  DateTime? parsedPromiseDate;

  String intent;

  double confidence;

  bool reviewed;

  DateTime receivedAt;

  /// Returns a shallow copy of this [WhatsAppInbound]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  WhatsAppInbound copyWith({
    int? id,
    int? shopId,
    int? customerId,
    String? fromPhone,
    String? rawText,
    DateTime? parsedPromiseDate,
    String? intent,
    double? confidence,
    bool? reviewed,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'shopId': shopId,
      if (customerId != null) 'customerId': customerId,
      'fromPhone': fromPhone,
      'rawText': rawText,
      if (parsedPromiseDate != null)
        'parsedPromiseDate': parsedPromiseDate?.toJson(),
      'intent': intent,
      'confidence': confidence,
      'reviewed': reviewed,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WhatsAppInboundImpl extends WhatsAppInbound {
  _WhatsAppInboundImpl({
    int? id,
    required int shopId,
    int? customerId,
    required String fromPhone,
    required String rawText,
    DateTime? parsedPromiseDate,
    required String intent,
    required double confidence,
    bool? reviewed,
    required DateTime receivedAt,
  }) : super._(
          id: id,
          shopId: shopId,
          customerId: customerId,
          fromPhone: fromPhone,
          rawText: rawText,
          parsedPromiseDate: parsedPromiseDate,
          intent: intent,
          confidence: confidence,
          reviewed: reviewed,
          receivedAt: receivedAt,
        );

  /// Returns a shallow copy of this [WhatsAppInbound]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  WhatsAppInbound copyWith({
    Object? id = _Undefined,
    int? shopId,
    Object? customerId = _Undefined,
    String? fromPhone,
    String? rawText,
    Object? parsedPromiseDate = _Undefined,
    String? intent,
    double? confidence,
    bool? reviewed,
    DateTime? receivedAt,
  }) {
    return WhatsAppInbound(
      id: id is int? ? id : this.id,
      shopId: shopId ?? this.shopId,
      customerId: customerId is int? ? customerId : this.customerId,
      fromPhone: fromPhone ?? this.fromPhone,
      rawText: rawText ?? this.rawText,
      parsedPromiseDate: parsedPromiseDate is DateTime?
          ? parsedPromiseDate
          : this.parsedPromiseDate,
      intent: intent ?? this.intent,
      confidence: confidence ?? this.confidence,
      reviewed: reviewed ?? this.reviewed,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}
