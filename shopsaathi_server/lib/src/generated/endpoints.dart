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
import '../endpoints/dashboard_endpoint.dart' as _i2;
import '../endpoints/item_endpoint.dart' as _i3;
import '../endpoints/khata_endpoint.dart' as _i4;
import '../endpoints/onboarding_endpoint.dart' as _i5;
import '../endpoints/pricing_endpoint.dart' as _i6;
import '../endpoints/reminder_endpoint.dart' as _i7;
import '../endpoints/sale_endpoint.dart' as _i8;
import '../endpoints/stock_endpoint.dart' as _i9;
import '../endpoints/supplier_bill_endpoint.dart' as _i10;
import '../endpoints/sync_endpoint.dart' as _i11;
import '../endpoints/voice_endpoint.dart' as _i12;
import '../endpoints/webhook_endpoint.dart' as _i13;
import 'package:shopsaathi_server/src/generated/item.dart' as _i14;
import 'package:shopsaathi_server/src/generated/customer.dart' as _i15;
import 'package:shopsaathi_server/src/generated/sale_line.dart' as _i16;
import 'package:shopsaathi_server/src/generated/stock_movement.dart' as _i17;
import 'package:shopsaathi_server/src/generated/sync_op.dart' as _i18;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'dashboard': _i2.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'item': _i3.ItemEndpoint()
        ..initialize(
          server,
          'item',
          null,
        ),
      'khata': _i4.KhataEndpoint()
        ..initialize(
          server,
          'khata',
          null,
        ),
      'onboarding': _i5.OnboardingEndpoint()
        ..initialize(
          server,
          'onboarding',
          null,
        ),
      'pricing': _i6.PricingEndpoint()
        ..initialize(
          server,
          'pricing',
          null,
        ),
      'reminder': _i7.ReminderEndpoint()
        ..initialize(
          server,
          'reminder',
          null,
        ),
      'sale': _i8.SaleEndpoint()
        ..initialize(
          server,
          'sale',
          null,
        ),
      'stock': _i9.StockEndpoint()
        ..initialize(
          server,
          'stock',
          null,
        ),
      'supplierBill': _i10.SupplierBillEndpoint()
        ..initialize(
          server,
          'supplierBill',
          null,
        ),
      'sync': _i11.SyncEndpoint()
        ..initialize(
          server,
          'sync',
          null,
        ),
      'voice': _i12.VoiceEndpoint()
        ..initialize(
          server,
          'voice',
          null,
        ),
      'webhook': _i13.WebhookEndpoint()
        ..initialize(
          server,
          'webhook',
          null,
        ),
    };
    connectors['dashboard'] = _i1.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'getHomeSummary': _i1.MethodConnector(
          name: 'getHomeSummary',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['dashboard'] as _i2.DashboardEndpoint).getHomeSummary(
            session,
            params['shopId'],
          ),
        )
      },
    );
    connectors['item'] = _i1.EndpointConnector(
      name: 'item',
      endpoint: endpoints['item']!,
      methodConnectors: {
        'listItems': _i1.MethodConnector(
          name: 'listItems',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'includeArchived': _i1.ParameterDescription(
              name: 'includeArchived',
              type: _i1.getType<bool>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['item'] as _i3.ItemEndpoint).listItems(
            session,
            params['shopId'],
            includeArchived: params['includeArchived'],
          ),
        ),
        'addItem': _i1.MethodConnector(
          name: 'addItem',
          params: {
            'item': _i1.ParameterDescription(
              name: 'item',
              type: _i1.getType<_i14.Item>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['item'] as _i3.ItemEndpoint).addItem(
            session,
            params['item'],
          ),
        ),
        'updateItem': _i1.MethodConnector(
          name: 'updateItem',
          params: {
            'item': _i1.ParameterDescription(
              name: 'item',
              type: _i1.getType<_i14.Item>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['item'] as _i3.ItemEndpoint).updateItem(
            session,
            params['item'],
          ),
        ),
        'archiveItem': _i1.MethodConnector(
          name: 'archiveItem',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['item'] as _i3.ItemEndpoint).archiveItem(
            session,
            params['itemId'],
          ),
        ),
      },
    );
    connectors['khata'] = _i1.EndpointConnector(
      name: 'khata',
      endpoint: endpoints['khata']!,
      methodConnectors: {
        'createCustomer': _i1.MethodConnector(
          name: 'createCustomer',
          params: {
            'customer': _i1.ParameterDescription(
              name: 'customer',
              type: _i1.getType<_i15.Customer>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).createCustomer(
            session,
            params['customer'],
          ),
        ),
        'listCustomers': _i1.MethodConnector(
          name: 'listCustomers',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).listCustomers(
            session,
            params['shopId'],
          ),
        ),
        'getPendingBalancePaise': _i1.MethodConnector(
          name: 'getPendingBalancePaise',
          params: {
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).getPendingBalancePaise(
            session,
            params['customerId'],
          ),
        ),
        'addCredit': _i1.MethodConnector(
          name: 'addCredit',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'amountPaise': _i1.ParameterDescription(
              name: 'amountPaise',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'note': _i1.ParameterDescription(
              name: 'note',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'clientOpId': _i1.ParameterDescription(
              name: 'clientOpId',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).addCredit(
            session,
            shopId: params['shopId'],
            customerId: params['customerId'],
            amountPaise: params['amountPaise'],
            note: params['note'],
            clientOpId: params['clientOpId'],
          ),
        ),
        'recordPayment': _i1.MethodConnector(
          name: 'recordPayment',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'amountPaise': _i1.ParameterDescription(
              name: 'amountPaise',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'note': _i1.ParameterDescription(
              name: 'note',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'clientOpId': _i1.ParameterDescription(
              name: 'clientOpId',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).recordPayment(
            session,
            shopId: params['shopId'],
            customerId: params['customerId'],
            amountPaise: params['amountPaise'],
            note: params['note'],
            clientOpId: params['clientOpId'],
          ),
        ),
        'reverseEntry': _i1.MethodConnector(
          name: 'reverseEntry',
          params: {
            'entryId': _i1.ParameterDescription(
              name: 'entryId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['khata'] as _i4.KhataEndpoint).reverseEntry(
            session,
            params['entryId'],
          ),
        ),
      },
    );
    connectors['onboarding'] = _i1.EndpointConnector(
      name: 'onboarding',
      endpoint: endpoints['onboarding']!,
      methodConnectors: {
        'loadStarterPack': _i1.MethodConnector(
          name: 'loadStarterPack',
          params: {
            'shopName': _i1.ParameterDescription(
              name: 'shopName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'ownerName': _i1.ParameterDescription(
              name: 'ownerName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'language': _i1.ParameterDescription(
              name: 'language',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['onboarding'] as _i5.OnboardingEndpoint)
                  .loadStarterPack(
            session,
            shopName: params['shopName'],
            ownerName: params['ownerName'],
            language: params['language'],
          ),
        )
      },
    );
    connectors['pricing'] = _i1.EndpointConnector(
      name: 'pricing',
      endpoint: endpoints['pricing']!,
      methodConnectors: {
        'updatePrice': _i1.MethodConnector(
          name: 'updatePrice',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'sellPricePerUnitPaise': _i1.ParameterDescription(
              name: 'sellPricePerUnitPaise',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'costPricePerUnitPaise': _i1.ParameterDescription(
              name: 'costPricePerUnitPaise',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'createdBy': _i1.ParameterDescription(
              name: 'createdBy',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'effectiveFrom': _i1.ParameterDescription(
              name: 'effectiveFrom',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['pricing'] as _i6.PricingEndpoint).updatePrice(
            session,
            itemId: params['itemId'],
            sellPricePerUnitPaise: params['sellPricePerUnitPaise'],
            costPricePerUnitPaise: params['costPricePerUnitPaise'],
            createdBy: params['createdBy'],
            effectiveFrom: params['effectiveFrom'],
          ),
        ),
        'getPriceHistory': _i1.MethodConnector(
          name: 'getPriceHistory',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['pricing'] as _i6.PricingEndpoint).getPriceHistory(
            session,
            params['itemId'],
          ),
        ),
        'getCurrentPrice': _i1.MethodConnector(
          name: 'getCurrentPrice',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['pricing'] as _i6.PricingEndpoint).getCurrentPrice(
            session,
            params['itemId'],
          ),
        ),
      },
    );
    connectors['reminder'] = _i1.EndpointConnector(
      name: 'reminder',
      endpoint: endpoints['reminder']!,
      methodConnectors: {
        'draftDuesReminder': _i1.MethodConnector(
          name: 'draftDuesReminder',
          params: {
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reminder'] as _i7.ReminderEndpoint).draftDuesReminder(
            session,
            params['customerId'],
          ),
        ),
        'approveAndSend': _i1.MethodConnector(
          name: 'approveAndSend',
          params: {
            'draftId': _i1.ParameterDescription(
              name: 'draftId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'editedText': _i1.ParameterDescription(
              name: 'editedText',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reminder'] as _i7.ReminderEndpoint).approveAndSend(
            session,
            draftId: params['draftId'],
            editedText: params['editedText'],
          ),
        ),
        'discardDraft': _i1.MethodConnector(
          name: 'discardDraft',
          params: {
            'draftId': _i1.ParameterDescription(
              name: 'draftId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reminder'] as _i7.ReminderEndpoint).discardDraft(
            session,
            params['draftId'],
          ),
        ),
      },
    );
    connectors['sale'] = _i1.EndpointConnector(
      name: 'sale',
      endpoint: endpoints['sale']!,
      methodConnectors: {
        'commitSale': _i1.MethodConnector(
          name: 'commitSale',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'draftLines': _i1.ParameterDescription(
              name: 'draftLines',
              type: _i1.getType<List<_i16.SaleLine>>(),
              nullable: false,
            ),
            'source': _i1.ParameterDescription(
              name: 'source',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'paymentMode': _i1.ParameterDescription(
              name: 'paymentMode',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'customerId': _i1.ParameterDescription(
              name: 'customerId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'clientOpId': _i1.ParameterDescription(
              name: 'clientOpId',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['sale'] as _i8.SaleEndpoint).commitSale(
            session,
            shopId: params['shopId'],
            draftLines: params['draftLines'],
            source: params['source'],
            paymentMode: params['paymentMode'],
            customerId: params['customerId'],
            clientOpId: params['clientOpId'],
          ),
        ),
        'reverseSale': _i1.MethodConnector(
          name: 'reverseSale',
          params: {
            'saleId': _i1.ParameterDescription(
              name: 'saleId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['sale'] as _i8.SaleEndpoint).reverseSale(
            session,
            params['saleId'],
          ),
        ),
      },
    );
    connectors['stock'] = _i1.EndpointConnector(
      name: 'stock',
      endpoint: endpoints['stock']!,
      methodConnectors: {
        'getItemStockBase': _i1.MethodConnector(
          name: 'getItemStockBase',
          params: {
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['stock'] as _i9.StockEndpoint).getItemStockBase(
            session,
            params['itemId'],
          ),
        ),
        'adjustStock': _i1.MethodConnector(
          name: 'adjustStock',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'itemId': _i1.ParameterDescription(
              name: 'itemId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'deltaBase': _i1.ParameterDescription(
              name: 'deltaBase',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'reason': _i1.ParameterDescription(
              name: 'reason',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'note': _i1.ParameterDescription(
              name: 'note',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['stock'] as _i9.StockEndpoint).adjustStock(
            session,
            shopId: params['shopId'],
            itemId: params['itemId'],
            deltaBase: params['deltaBase'],
            reason: params['reason'],
            note: params['note'],
          ),
        ),
      },
    );
    connectors['supplierBill'] = _i1.EndpointConnector(
      name: 'supplierBill',
      endpoint: endpoints['supplierBill']!,
      methodConnectors: {
        'submitBillPhoto': _i1.MethodConnector(
          name: 'submitBillPhoto',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'imageUrl': _i1.ParameterDescription(
              name: 'imageUrl',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'imageBase64': _i1.ParameterDescription(
              name: 'imageBase64',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'supplierName': _i1.ParameterDescription(
              name: 'supplierName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['supplierBill'] as _i10.SupplierBillEndpoint)
                  .submitBillPhoto(
            session,
            shopId: params['shopId'],
            imageUrl: params['imageUrl'],
            imageBase64: params['imageBase64'],
            supplierName: params['supplierName'],
          ),
        ),
        'confirmStockIn': _i1.MethodConnector(
          name: 'confirmStockIn',
          params: {
            'billId': _i1.ParameterDescription(
              name: 'billId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'confirmedMovements': _i1.ParameterDescription(
              name: 'confirmedMovements',
              type: _i1.getType<List<_i17.StockMovement>>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['supplierBill'] as _i10.SupplierBillEndpoint)
                  .confirmStockIn(
            session,
            billId: params['billId'],
            confirmedMovements: params['confirmedMovements'],
          ),
        ),
      },
    );
    connectors['sync'] = _i1.EndpointConnector(
      name: 'sync',
      endpoint: endpoints['sync']!,
      methodConnectors: {
        'applyOps': _i1.MethodConnector(
          name: 'applyOps',
          params: {
            'ops': _i1.ParameterDescription(
              name: 'ops',
              type: _i1.getType<List<_i18.SyncOp>>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['sync'] as _i11.SyncEndpoint).applyOps(
            session,
            params['ops'],
          ),
        )
      },
    );
    connectors['voice'] = _i1.EndpointConnector(
      name: 'voice',
      endpoint: endpoints['voice']!,
      methodConnectors: {
        'parseAndResolve': _i1.MethodConnector(
          name: 'parseAndResolve',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'transcript': _i1.ParameterDescription(
              name: 'transcript',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'language': _i1.ParameterDescription(
              name: 'language',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['voice'] as _i12.VoiceEndpoint).parseAndResolve(
            session,
            shopId: params['shopId'],
            transcript: params['transcript'],
            language: params['language'],
          ),
        )
      },
    );
    connectors['webhook'] = _i1.EndpointConnector(
      name: 'webhook',
      endpoint: endpoints['webhook']!,
      methodConnectors: {
        'onWhatsAppReply': _i1.MethodConnector(
          name: 'onWhatsAppReply',
          params: {
            'shopId': _i1.ParameterDescription(
              name: 'shopId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'fromPhone': _i1.ParameterDescription(
              name: 'fromPhone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'rawText': _i1.ParameterDescription(
              name: 'rawText',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'intent': _i1.ParameterDescription(
              name: 'intent',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'confidence': _i1.ParameterDescription(
              name: 'confidence',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'parsedPromiseDate': _i1.ParameterDescription(
              name: 'parsedPromiseDate',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['webhook'] as _i13.WebhookEndpoint).onWhatsAppReply(
            session,
            shopId: params['shopId'],
            fromPhone: params['fromPhone'],
            rawText: params['rawText'],
            intent: params['intent'],
            confidence: params['confidence'],
            parsedPromiseDate: params['parsedPromiseDate'],
          ),
        )
      },
    );
  }
}
