/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:serverpod/serverpod.dart' as _i1;

abstract class ParsedIntentLine
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ParsedIntentLine._({
    required this.rawName,
    this.matchedItemId,
    this.matchedItemName,
    required this.suggestions,
    this.qtyBase,
    this.lineTotalPaise,
    this.unitPricePaise,
    this.costPricePaise,
    required this.confidence,
    required this.isReverseCalculated,
    required this.needsDisambiguation,
  });

  factory ParsedIntentLine({
    required String rawName,
    int? matchedItemId,
    String? matchedItemName,
    required List<String> suggestions,
    int? qtyBase,
    int? lineTotalPaise,
    int? unitPricePaise,
    int? costPricePaise,
    required double confidence,
    required bool isReverseCalculated,
    required bool needsDisambiguation,
  }) = _ParsedIntentLineImpl;

  factory ParsedIntentLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParsedIntentLine(
      rawName: jsonSerialization['rawName'] as String,
      matchedItemId: jsonSerialization['matchedItemId'] as int?,
      matchedItemName: jsonSerialization['matchedItemName'] as String?,
      suggestions: (jsonSerialization['suggestions'] as List)
          .map((e) => e as String)
          .toList(),
      qtyBase: jsonSerialization['qtyBase'] as int?,
      lineTotalPaise: jsonSerialization['lineTotalPaise'] as int?,
      unitPricePaise: jsonSerialization['unitPricePaise'] as int?,
      costPricePaise: jsonSerialization['costPricePaise'] as int?,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      isReverseCalculated: jsonSerialization['isReverseCalculated'] as bool,
      needsDisambiguation: jsonSerialization['needsDisambiguation'] as bool,
    );
  }

  String rawName;

  int? matchedItemId;

  String? matchedItemName;

  List<String> suggestions;

  int? qtyBase;

  int? lineTotalPaise;

  int? unitPricePaise;

  int? costPricePaise;

  double confidence;

  bool isReverseCalculated;

  bool needsDisambiguation;

  /// Returns a shallow copy of this [ParsedIntentLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ParsedIntentLine copyWith({
    String? rawName,
    int? matchedItemId,
    String? matchedItemName,
    List<String>? suggestions,
    int? qtyBase,
    int? lineTotalPaise,
    int? unitPricePaise,
    int? costPricePaise,
    double? confidence,
    bool? isReverseCalculated,
    bool? needsDisambiguation,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'rawName': rawName,
      if (matchedItemId != null) 'matchedItemId': matchedItemId,
      if (matchedItemName != null) 'matchedItemName': matchedItemName,
      'suggestions': suggestions.toJson(),
      if (qtyBase != null) 'qtyBase': qtyBase,
      if (lineTotalPaise != null) 'lineTotalPaise': lineTotalPaise,
      if (unitPricePaise != null) 'unitPricePaise': unitPricePaise,
      if (costPricePaise != null) 'costPricePaise': costPricePaise,
      'confidence': confidence,
      'isReverseCalculated': isReverseCalculated,
      'needsDisambiguation': needsDisambiguation,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'rawName': rawName,
      if (matchedItemId != null) 'matchedItemId': matchedItemId,
      if (matchedItemName != null) 'matchedItemName': matchedItemName,
      'suggestions': suggestions.toJson(),
      if (qtyBase != null) 'qtyBase': qtyBase,
      if (lineTotalPaise != null) 'lineTotalPaise': lineTotalPaise,
      if (unitPricePaise != null) 'unitPricePaise': unitPricePaise,
      if (costPricePaise != null) 'costPricePaise': costPricePaise,
      'confidence': confidence,
      'isReverseCalculated': isReverseCalculated,
      'needsDisambiguation': needsDisambiguation,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ParsedIntentLineImpl extends ParsedIntentLine {
  _ParsedIntentLineImpl({
    required String rawName,
    int? matchedItemId,
    String? matchedItemName,
    required List<String> suggestions,
    int? qtyBase,
    int? lineTotalPaise,
    int? unitPricePaise,
    int? costPricePaise,
    required double confidence,
    required bool isReverseCalculated,
    required bool needsDisambiguation,
  }) : super._(
          rawName: rawName,
          matchedItemId: matchedItemId,
          matchedItemName: matchedItemName,
          suggestions: suggestions,
          qtyBase: qtyBase,
          lineTotalPaise: lineTotalPaise,
          unitPricePaise: unitPricePaise,
          costPricePaise: costPricePaise,
          confidence: confidence,
          isReverseCalculated: isReverseCalculated,
          needsDisambiguation: needsDisambiguation,
        );

  /// Returns a shallow copy of this [ParsedIntentLine]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ParsedIntentLine copyWith({
    String? rawName,
    Object? matchedItemId = _Undefined,
    Object? matchedItemName = _Undefined,
    List<String>? suggestions,
    Object? qtyBase = _Undefined,
    Object? lineTotalPaise = _Undefined,
    Object? unitPricePaise = _Undefined,
    Object? costPricePaise = _Undefined,
    double? confidence,
    bool? isReverseCalculated,
    bool? needsDisambiguation,
  }) {
    return ParsedIntentLine(
      rawName: rawName ?? this.rawName,
      matchedItemId: matchedItemId is int? ? matchedItemId : this.matchedItemId,
      matchedItemName:
          matchedItemName is String? ? matchedItemName : this.matchedItemName,
      suggestions: suggestions ?? this.suggestions.map((e0) => e0).toList(),
      qtyBase: qtyBase is int? ? qtyBase : this.qtyBase,
      lineTotalPaise:
          lineTotalPaise is int? ? lineTotalPaise : this.lineTotalPaise,
      unitPricePaise:
          unitPricePaise is int? ? unitPricePaise : this.unitPricePaise,
      costPricePaise:
          costPricePaise is int? ? costPricePaise : this.costPricePaise,
      confidence: confidence ?? this.confidence,
      isReverseCalculated: isReverseCalculated ?? this.isReverseCalculated,
      needsDisambiguation: needsDisambiguation ?? this.needsDisambiguation,
    );
  }
}
