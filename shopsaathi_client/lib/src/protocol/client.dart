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
import 'dart:async' as _i2;
import 'package:shopsaathi_client/src/protocol/item.dart' as _i3;
import 'package:shopsaathi_client/src/protocol/customer.dart' as _i4;
import 'package:shopsaathi_client/src/protocol/khata_entry.dart' as _i5;
import 'package:shopsaathi_client/src/protocol/shop.dart' as _i6;
import 'package:shopsaathi_client/src/protocol/item_price.dart' as _i7;
import 'package:shopsaathi_client/src/protocol/message_draft.dart' as _i8;
import 'package:shopsaathi_client/src/protocol/sale.dart' as _i9;
import 'package:shopsaathi_client/src/protocol/sale_line.dart' as _i10;
import 'package:shopsaathi_client/src/protocol/stock_movement.dart' as _i11;
import 'package:shopsaathi_client/src/protocol/supplier_bill.dart' as _i12;
import 'package:shopsaathi_client/src/protocol/sync_op.dart' as _i13;
import 'package:shopsaathi_client/src/protocol/parsed_intent.dart' as _i14;
import 'protocol.dart' as _i15;

/// {@category Endpoint}
class EndpointDashboard extends _i1.EndpointRef {
  EndpointDashboard(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  /// Returns the 9 PM Closing Check summary in a single call.
  _i2.Future<Map<String, dynamic>> getHomeSummary(int shopId) =>
      caller.callServerEndpoint<Map<String, dynamic>>(
        'dashboard',
        'getHomeSummary',
        {'shopId': shopId},
      );
}

/// {@category Endpoint}
class EndpointItem extends _i1.EndpointRef {
  EndpointItem(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'item';

  _i2.Future<List<_i3.Item>> listItems(
    int shopId, {
    required bool includeArchived,
  }) =>
      caller.callServerEndpoint<List<_i3.Item>>(
        'item',
        'listItems',
        {
          'shopId': shopId,
          'includeArchived': includeArchived,
        },
      );

  _i2.Future<_i3.Item> addItem(_i3.Item item) =>
      caller.callServerEndpoint<_i3.Item>(
        'item',
        'addItem',
        {'item': item},
      );

  _i2.Future<_i3.Item> updateItem(_i3.Item item) =>
      caller.callServerEndpoint<_i3.Item>(
        'item',
        'updateItem',
        {'item': item},
      );

  _i2.Future<void> archiveItem(int itemId) => caller.callServerEndpoint<void>(
        'item',
        'archiveItem',
        {'itemId': itemId},
      );
}

/// {@category Endpoint}
class EndpointKhata extends _i1.EndpointRef {
  EndpointKhata(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'khata';

  _i2.Future<_i4.Customer> createCustomer(_i4.Customer customer) =>
      caller.callServerEndpoint<_i4.Customer>(
        'khata',
        'createCustomer',
        {'customer': customer},
      );

  _i2.Future<List<_i4.Customer>> listCustomers(int shopId) =>
      caller.callServerEndpoint<List<_i4.Customer>>(
        'khata',
        'listCustomers',
        {'shopId': shopId},
      );

  _i2.Future<int> getPendingBalancePaise(int customerId) =>
      caller.callServerEndpoint<int>(
        'khata',
        'getPendingBalancePaise',
        {'customerId': customerId},
      );

  _i2.Future<_i5.KhataEntry> addCredit({
    required int shopId,
    required int customerId,
    required int amountPaise,
    String? note,
    String? clientOpId,
  }) =>
      caller.callServerEndpoint<_i5.KhataEntry>(
        'khata',
        'addCredit',
        {
          'shopId': shopId,
          'customerId': customerId,
          'amountPaise': amountPaise,
          'note': note,
          'clientOpId': clientOpId,
        },
      );

  _i2.Future<_i5.KhataEntry> recordPayment({
    required int shopId,
    required int customerId,
    required int amountPaise,
    String? note,
    String? clientOpId,
  }) =>
      caller.callServerEndpoint<_i5.KhataEntry>(
        'khata',
        'recordPayment',
        {
          'shopId': shopId,
          'customerId': customerId,
          'amountPaise': amountPaise,
          'note': note,
          'clientOpId': clientOpId,
        },
      );

  _i2.Future<_i5.KhataEntry> reverseEntry(int entryId) =>
      caller.callServerEndpoint<_i5.KhataEntry>(
        'khata',
        'reverseEntry',
        {'entryId': entryId},
      );
}

/// {@category Endpoint}
class EndpointOnboarding extends _i1.EndpointRef {
  EndpointOnboarding(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'onboarding';

  /// Creates a shop (if needed) and seeds the 25-item Starter Kirana Pack.
  _i2.Future<_i6.Shop> loadStarterPack({
    required String shopName,
    required String ownerName,
    required String language,
  }) =>
      caller.callServerEndpoint<_i6.Shop>(
        'onboarding',
        'loadStarterPack',
        {
          'shopName': shopName,
          'ownerName': ownerName,
          'language': language,
        },
      );
}

/// {@category Endpoint}
class EndpointPricing extends _i1.EndpointRef {
  EndpointPricing(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'pricing';

  /// Appends a new effective-dated price version; never overwrites earlier prices.
  _i2.Future<_i7.ItemPrice> updatePrice({
    required int itemId,
    required int sellPricePerUnitPaise,
    required int costPricePerUnitPaise,
    required String createdBy,
    DateTime? effectiveFrom,
  }) =>
      caller.callServerEndpoint<_i7.ItemPrice>(
        'pricing',
        'updatePrice',
        {
          'itemId': itemId,
          'sellPricePerUnitPaise': sellPricePerUnitPaise,
          'costPricePerUnitPaise': costPricePerUnitPaise,
          'createdBy': createdBy,
          'effectiveFrom': effectiveFrom,
        },
      );

  _i2.Future<List<_i7.ItemPrice>> getPriceHistory(int itemId) =>
      caller.callServerEndpoint<List<_i7.ItemPrice>>(
        'pricing',
        'getPriceHistory',
        {'itemId': itemId},
      );

  _i2.Future<_i7.ItemPrice?> getCurrentPrice(int itemId) =>
      caller.callServerEndpoint<_i7.ItemPrice?>(
        'pricing',
        'getCurrentPrice',
        {'itemId': itemId},
      );
}

/// {@category Endpoint}
class EndpointReminder extends _i1.EndpointRef {
  EndpointReminder(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reminder';

  /// Drafts a polite dues reminder via n8n W3. Never sends automatically.
  _i2.Future<_i8.MessageDraft> draftDuesReminder(int customerId) =>
      caller.callServerEndpoint<_i8.MessageDraft>(
        'reminder',
        'draftDuesReminder',
        {'customerId': customerId},
      );

  /// Human-in-the-loop: only sends after shopkeeper explicitly taps Approve.
  _i2.Future<_i8.MessageDraft> approveAndSend({
    required int draftId,
    String? editedText,
  }) =>
      caller.callServerEndpoint<_i8.MessageDraft>(
        'reminder',
        'approveAndSend',
        {
          'draftId': draftId,
          'editedText': editedText,
        },
      );

  _i2.Future<_i8.MessageDraft> discardDraft(int draftId) =>
      caller.callServerEndpoint<_i8.MessageDraft>(
        'reminder',
        'discardDraft',
        {'draftId': draftId},
      );
}

/// {@category Endpoint}
class EndpointSale extends _i1.EndpointRef {
  EndpointSale(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sale';

  /// Commits a sale with price-locked SaleLine snapshots and StockMovements.
  _i2.Future<_i9.Sale> commitSale({
    required int shopId,
    required List<_i10.SaleLine> draftLines,
    required String source,
    required String paymentMode,
    int? customerId,
    String? clientOpId,
  }) =>
      caller.callServerEndpoint<_i9.Sale>(
        'sale',
        'commitSale',
        {
          'shopId': shopId,
          'draftLines': draftLines,
          'source': source,
          'paymentMode': paymentMode,
          'customerId': customerId,
          'clientOpId': clientOpId,
        },
      );

  /// 5-second Undo: creates a reversing Sale + StockMovements (never hard deletes).
  _i2.Future<_i9.Sale> reverseSale(int saleId) =>
      caller.callServerEndpoint<_i9.Sale>(
        'sale',
        'reverseSale',
        {'saleId': saleId},
      );
}

/// {@category Endpoint}
class EndpointStock extends _i1.EndpointRef {
  EndpointStock(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'stock';

  _i2.Future<int> getItemStockBase(int itemId) =>
      caller.callServerEndpoint<int>(
        'stock',
        'getItemStockBase',
        {'itemId': itemId},
      );

  _i2.Future<_i11.StockMovement> adjustStock({
    required int shopId,
    required int itemId,
    required int deltaBase,
    required String reason,
    String? note,
  }) =>
      caller.callServerEndpoint<_i11.StockMovement>(
        'stock',
        'adjustStock',
        {
          'shopId': shopId,
          'itemId': itemId,
          'deltaBase': deltaBase,
          'reason': reason,
          'note': note,
        },
      );
}

/// {@category Endpoint}
class EndpointSupplierBill extends _i1.EndpointRef {
  EndpointSupplierBill(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'supplierBill';

  /// Submits a supplier bill photo to n8n W2 for OCR + LLM line extraction.
  /// Never auto-commits stock; returns pending SupplierBill for user confirmation.
  _i2.Future<_i12.SupplierBill> submitBillPhoto({
    required int shopId,
    required String imageUrl,
    required String imageBase64,
    String? supplierName,
  }) =>
      caller.callServerEndpoint<_i12.SupplierBill>(
        'supplierBill',
        'submitBillPhoto',
        {
          'shopId': shopId,
          'imageUrl': imageUrl,
          'imageBase64': imageBase64,
          'supplierName': supplierName,
        },
      );

  /// Commits confirmed stock-in movements from a SupplierBill.
  _i2.Future<_i12.SupplierBill> confirmStockIn({
    required int billId,
    required List<_i11.StockMovement> confirmedMovements,
  }) =>
      caller.callServerEndpoint<_i12.SupplierBill>(
        'supplierBill',
        'confirmStockIn',
        {
          'billId': billId,
          'confirmedMovements': confirmedMovements,
        },
      );
}

/// {@category Endpoint}
class EndpointSync extends _i1.EndpointRef {
  EndpointSync(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sync';

  /// Idempotent replay of offline operations keyed by [clientOpId].
  _i2.Future<List<String>> applyOps(List<_i13.SyncOp> ops) =>
      caller.callServerEndpoint<List<String>>(
        'sync',
        'applyOps',
        {'ops': ops},
      );
}

/// {@category Endpoint}
class EndpointVoice extends _i1.EndpointRef {
  EndpointVoice(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'voice';

  /// Calls n8n W1 to extract intent, then performs authoritative matching & pricing in Serverpod.
  _i2.Future<List<_i14.ParsedIntentLine>> parseAndResolve({
    required int shopId,
    required String transcript,
    required String language,
  }) =>
      caller.callServerEndpoint<List<_i14.ParsedIntentLine>>(
        'voice',
        'parseAndResolve',
        {
          'shopId': shopId,
          'transcript': transcript,
          'language': language,
        },
      );
}

/// {@category Endpoint}
class EndpointWebhook extends _i1.EndpointRef {
  EndpointWebhook(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'webhook';

  /// Receives parsed WhatsApp reply from n8n W4 and updates Customer promise badge.
  _i2.Future<void> onWhatsAppReply({
    required int shopId,
    required String fromPhone,
    required String rawText,
    required String intent,
    required double confidence,
    DateTime? parsedPromiseDate,
  }) =>
      caller.callServerEndpoint<void>(
        'webhook',
        'onWhatsAppReply',
        {
          'shopId': shopId,
          'fromPhone': fromPhone,
          'rawText': rawText,
          'intent': intent,
          'confidence': confidence,
          'parsedPromiseDate': parsedPromiseDate,
        },
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i15.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    dashboard = EndpointDashboard(this);
    item = EndpointItem(this);
    khata = EndpointKhata(this);
    onboarding = EndpointOnboarding(this);
    pricing = EndpointPricing(this);
    reminder = EndpointReminder(this);
    sale = EndpointSale(this);
    stock = EndpointStock(this);
    supplierBill = EndpointSupplierBill(this);
    sync = EndpointSync(this);
    voice = EndpointVoice(this);
    webhook = EndpointWebhook(this);
  }

  late final EndpointDashboard dashboard;

  late final EndpointItem item;

  late final EndpointKhata khata;

  late final EndpointOnboarding onboarding;

  late final EndpointPricing pricing;

  late final EndpointReminder reminder;

  late final EndpointSale sale;

  late final EndpointStock stock;

  late final EndpointSupplierBill supplierBill;

  late final EndpointSync sync;

  late final EndpointVoice voice;

  late final EndpointWebhook webhook;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'dashboard': dashboard,
        'item': item,
        'khata': khata,
        'onboarding': onboarding,
        'pricing': pricing,
        'reminder': reminder,
        'sale': sale,
        'stock': stock,
        'supplierBill': supplierBill,
        'sync': sync,
        'voice': voice,
        'webhook': webhook,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
