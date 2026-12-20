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
import 'customer.dart' as _i2;
import 'item.dart' as _i3;
import 'item_price.dart' as _i4;
import 'khata_entry.dart' as _i5;
import 'message_draft.dart' as _i6;
import 'parsed_intent.dart' as _i7;
import 'sale.dart' as _i8;
import 'sale_line.dart' as _i9;
import 'shop.dart' as _i10;
import 'stock_movement.dart' as _i11;
import 'supplier_bill.dart' as _i12;
import 'sync_op.dart' as _i13;
import 'whatsapp_inbound.dart' as _i14;
import 'package:shopsaathi_client/src/protocol/item.dart' as _i15;
import 'package:shopsaathi_client/src/protocol/customer.dart' as _i16;
import 'package:shopsaathi_client/src/protocol/item_price.dart' as _i17;
import 'package:shopsaathi_client/src/protocol/sale_line.dart' as _i18;
import 'package:shopsaathi_client/src/protocol/stock_movement.dart' as _i19;
import 'package:shopsaathi_client/src/protocol/sync_op.dart' as _i20;
import 'package:shopsaathi_client/src/protocol/parsed_intent.dart' as _i21;
export 'customer.dart';
export 'item.dart';
export 'item_price.dart';
export 'khata_entry.dart';
export 'message_draft.dart';
export 'parsed_intent.dart';
export 'sale.dart';
export 'sale_line.dart';
export 'shop.dart';
export 'stock_movement.dart';
export 'supplier_bill.dart';
export 'sync_op.dart';
export 'whatsapp_inbound.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Customer) {
      return _i2.Customer.fromJson(data) as T;
    }
    if (t == _i3.Item) {
      return _i3.Item.fromJson(data) as T;
    }
    if (t == _i4.ItemPrice) {
      return _i4.ItemPrice.fromJson(data) as T;
    }
    if (t == _i5.KhataEntry) {
      return _i5.KhataEntry.fromJson(data) as T;
    }
    if (t == _i6.MessageDraft) {
      return _i6.MessageDraft.fromJson(data) as T;
    }
    if (t == _i7.ParsedIntentLine) {
      return _i7.ParsedIntentLine.fromJson(data) as T;
    }
    if (t == _i8.Sale) {
      return _i8.Sale.fromJson(data) as T;
    }
    if (t == _i9.SaleLine) {
      return _i9.SaleLine.fromJson(data) as T;
    }
    if (t == _i10.Shop) {
      return _i10.Shop.fromJson(data) as T;
    }
    if (t == _i11.StockMovement) {
      return _i11.StockMovement.fromJson(data) as T;
    }
    if (t == _i12.SupplierBill) {
      return _i12.SupplierBill.fromJson(data) as T;
    }
    if (t == _i13.SyncOp) {
      return _i13.SyncOp.fromJson(data) as T;
    }
    if (t == _i14.WhatsAppInbound) {
      return _i14.WhatsAppInbound.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Customer?>()) {
      return (data != null ? _i2.Customer.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Item?>()) {
      return (data != null ? _i3.Item.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.ItemPrice?>()) {
      return (data != null ? _i4.ItemPrice.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.KhataEntry?>()) {
      return (data != null ? _i5.KhataEntry.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.MessageDraft?>()) {
      return (data != null ? _i6.MessageDraft.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.ParsedIntentLine?>()) {
      return (data != null ? _i7.ParsedIntentLine.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Sale?>()) {
      return (data != null ? _i8.Sale.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.SaleLine?>()) {
      return (data != null ? _i9.SaleLine.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Shop?>()) {
      return (data != null ? _i10.Shop.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.StockMovement?>()) {
      return (data != null ? _i11.StockMovement.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i12.SupplierBill?>()) {
      return (data != null ? _i12.SupplierBill.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.SyncOp?>()) {
      return (data != null ? _i13.SyncOp.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.WhatsAppInbound?>()) {
      return (data != null ? _i14.WhatsAppInbound.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == Map<String, dynamic>) {
      return (data as Map).map((k, v) =>
          MapEntry(deserialize<String>(k), deserialize<dynamic>(v))) as T;
    }
    if (t == List<_i15.Item>) {
      return (data as List).map((e) => deserialize<_i15.Item>(e)).toList() as T;
    }
    if (t == List<_i16.Customer>) {
      return (data as List).map((e) => deserialize<_i16.Customer>(e)).toList()
          as T;
    }
    if (t == List<_i17.ItemPrice>) {
      return (data as List).map((e) => deserialize<_i17.ItemPrice>(e)).toList()
          as T;
    }
    if (t == List<_i18.SaleLine>) {
      return (data as List).map((e) => deserialize<_i18.SaleLine>(e)).toList()
          as T;
    }
    if (t == List<_i19.StockMovement>) {
      return (data as List)
          .map((e) => deserialize<_i19.StockMovement>(e))
          .toList() as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i20.SyncOp>) {
      return (data as List).map((e) => deserialize<_i20.SyncOp>(e)).toList()
          as T;
    }
    if (t == List<_i21.ParsedIntentLine>) {
      return (data as List)
          .map((e) => deserialize<_i21.ParsedIntentLine>(e))
          .toList() as T;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Customer) {
      return 'Customer';
    }
    if (data is _i3.Item) {
      return 'Item';
    }
    if (data is _i4.ItemPrice) {
      return 'ItemPrice';
    }
    if (data is _i5.KhataEntry) {
      return 'KhataEntry';
    }
    if (data is _i6.MessageDraft) {
      return 'MessageDraft';
    }
    if (data is _i7.ParsedIntentLine) {
      return 'ParsedIntentLine';
    }
    if (data is _i8.Sale) {
      return 'Sale';
    }
    if (data is _i9.SaleLine) {
      return 'SaleLine';
    }
    if (data is _i10.Shop) {
      return 'Shop';
    }
    if (data is _i11.StockMovement) {
      return 'StockMovement';
    }
    if (data is _i12.SupplierBill) {
      return 'SupplierBill';
    }
    if (data is _i13.SyncOp) {
      return 'SyncOp';
    }
    if (data is _i14.WhatsAppInbound) {
      return 'WhatsAppInbound';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Customer') {
      return deserialize<_i2.Customer>(data['data']);
    }
    if (dataClassName == 'Item') {
      return deserialize<_i3.Item>(data['data']);
    }
    if (dataClassName == 'ItemPrice') {
      return deserialize<_i4.ItemPrice>(data['data']);
    }
    if (dataClassName == 'KhataEntry') {
      return deserialize<_i5.KhataEntry>(data['data']);
    }
    if (dataClassName == 'MessageDraft') {
      return deserialize<_i6.MessageDraft>(data['data']);
    }
    if (dataClassName == 'ParsedIntentLine') {
      return deserialize<_i7.ParsedIntentLine>(data['data']);
    }
    if (dataClassName == 'Sale') {
      return deserialize<_i8.Sale>(data['data']);
    }
    if (dataClassName == 'SaleLine') {
      return deserialize<_i9.SaleLine>(data['data']);
    }
    if (dataClassName == 'Shop') {
      return deserialize<_i10.Shop>(data['data']);
    }
    if (dataClassName == 'StockMovement') {
      return deserialize<_i11.StockMovement>(data['data']);
    }
    if (dataClassName == 'SupplierBill') {
      return deserialize<_i12.SupplierBill>(data['data']);
    }
    if (dataClassName == 'SyncOp') {
      return deserialize<_i13.SyncOp>(data['data']);
    }
    if (dataClassName == 'WhatsAppInbound') {
      return deserialize<_i14.WhatsAppInbound>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
