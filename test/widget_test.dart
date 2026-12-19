import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:shopsaathiii/l10n/app_strings.dart';
import 'package:shopsaathiii/main.dart';
import 'package:shopsaathiii/services/n8n_service.dart';
import 'package:shopsaathiii/services/nlp_parser.dart';
import 'package:shopsaathiii/state/shop_store.dart';

void main() {
  test('Reverse-rupee and fractional weight parsing', () {
    final store = ShopStore();
    final res = NlpParser.parseSaleInput(
      input: '₹30 sugar ivvu, 450g toor dal ivvu',
      items: store.items,
      customers: store.customers,
      currentLang: AppLanguage.en,
      currentPriceLookup: store.currentPriceFor,
    );

    expect(res.lines.length, 2);
    // Sugar at ₹50/kg -> ₹30 = 600g
    expect(res.lines[0].itemId, 'sugar');
    expect(res.lines[0].qtyBase, 600);
    expect(res.lines[0].lineTotalPaise, 3000);
    // Toor dal 450g at ₹140/kg = ₹63
    expect(res.lines[1].itemId, 'toor_dal');
    expect(res.lines[1].qtyBase, 450);
    expect(res.lines[1].lineTotalPaise, 6300);
  });

  test('Bare quantities, fractions, and reversed paid order calculate accurately', () {
    final store = ShopStore();
    final res = NlpParser.parseSaleInput(
      input: '5 eggs, 1/2 kg sugar, 2 soap, Ramesh ₹100 paid',
      items: store.items,
      customers: store.customers,
      currentLang: AppLanguage.en,
      currentPriceLookup: store.currentPriceFor,
    );

    expect(res.customerName, 'Ramesh');
    expect(res.paidPaise, 10000);
    expect(res.lines.length, 3);
    // 5 eggs @ ₹7 = ₹35
    expect(res.lines[0].itemId, 'eggs');
    expect(res.lines[0].qtyBase, 5);
    expect(res.lines[0].lineTotalPaise, 3500);
    // 1/2 kg sugar @ ₹50/kg = 500g = ₹25
    expect(res.lines[1].itemId, 'sugar');
    expect(res.lines[1].qtyBase, 500);
    expect(res.lines[1].lineTotalPaise, 2500);
    // 2 soap @ ₹35 = ₹70
    expect(res.lines[2].itemId, 'bath_soap');
    expect(res.lines[2].qtyBase, 2);
    expect(res.lines[2].lineTotalPaise, 7000);
  });

  test('Price locking keeps past sales unchanged when price updates', () {
    final store = ShopStore();
    final morningSale = store.todaysActiveSales.first;
    expect(morningSale.lines.first.unitPriceSnapshotPaise, 4500);

    store.updateItemPrice(
      itemId: 'sugar',
      newSellPricePaise: 5500,
      newCostPricePaise: 4600,
    );

    expect(store.todaysActiveSales.first.lines.first.unitPriceSnapshotPaise, 4500);
    expect(store.currentPriceFor('sugar').sellPricePaise, 5500);
  });

  test('N8nService sends chat_order payload and parses JSON response', () async {
    N8nService.testClient = MockClient((request) async {
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      expect(body['action'], 'chat_order');
      expect(body['message'], 'Customer took 2kg sugar, paid 50');
      return http.Response(
        jsonEncode({
          'status': 'ok',
          'needs_restock_approval': true,
          'draft_restock': 'Order 10kg Sugar from Primary Distributor',
        }),
        200,
      );
    });

    final result = await N8nService.sendAction(
      action: 'chat_order',
      payload: {'message': 'Customer took 2kg sugar, paid 50'},
    );
    N8nService.testClient = null;

    expect(result['status'], 'ok');
    expect(result['needs_restock_approval'], true);
  });

  testWidgets('ShopSaathiApp renders 5-tab navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopSaathiApp());
    expect(find.text('ShopSaathi'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Khata'), findsOneWidget);
    expect(find.text('Stock'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
