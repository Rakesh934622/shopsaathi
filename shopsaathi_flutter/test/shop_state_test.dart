import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopsaathi_flutter/core/network/serverpod_client_provider.dart';
import 'package:shopsaathi_flutter/core/state/shop_state.dart';
import 'package:shopsaathi_flutter/offline/local_db.dart';
import 'package:shopsaathi_flutter/offline/offline_queue.dart';
import 'package:shopsaathi_flutter/offline/sync_engine.dart';

/// Simulates the Serverpod `/sync/applyOps` endpoint echoing appliedIds.
MockClient _fakeServer({bool online = true}) {
  return MockClient((request) async {
    if (!online) {
      throw Exception('offline');
    }
    final body = jsonDecode(request.body) as Map<String, dynamic>;
    final ops = (body['ops'] as List? ?? []);
    final appliedIds = ops.map((o) => (o as Map)['clientOpId']).toList();
    return http.Response(jsonEncode({'appliedIds': appliedIds}), 200);
  });
}

Future<ShopState> _buildState({bool online = true}) async {
  SharedPreferences.setMockInitialValues({});
  final sync = SyncEngine(
    queue: OfflineQueue(),
    client: ServerpodClientProvider(
      baseUrl: 'http://test.local',
      httpClient: _fakeServer(online: online),
    ),
  );
  final state = ShopState(db: LocalDb(), syncEngine: sync);
  await state.init();
  return state;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('starts offline queue empty and loads seeded khata customers', () async {
    final state = await _buildState();
    expect(state.customers.length, 2);
    expect(state.customerById(2).pendingBalancePaise, 35000);
  });

  test('parses "₹30 sugar ivvu, 450g toor dal ivvu" into authoritative math', () async {
    final state = await _buildState();
    await state.loadStarterPack();

    final lines = state.parseSaleInput('₹30 sugar ivvu, 450g toor dal ivvu');
    expect(lines.length, 2);

    // ₹30 at ₹45/kg => 666.67 g, rounded to 667 g, total locked at ₹30.
    expect(lines[0].itemName, 'చక్కెర');
    expect(lines[0].qtyBase, 667);
    expect(lines[0].lineTotalPaise, 3000);
    expect(lines[0].isReverseCalculated, isTrue);

    // 450 g toor dal at ₹140/kg => ₹63.
    expect(lines[1].itemName, 'కందిపప్పు');
    expect(lines[1].qtyBase, 450);
    expect(lines[1].lineTotalPaise, 6300);
    expect(lines[1].isReverseCalculated, isFalse);
  });

  test('price update applies to new sales only and gives 600 g for ₹30 at ₹50/kg', () async {
    final state = await _buildState();
    await state.loadStarterPack();

    await state.updateItemPrice(1, 5000, 4200);
    final lines = state.parseSaleInput('₹30 sugar');
    expect(lines.single.qtyBase, 600);
    expect(lines.single.lineTotalPaise, 3000);
  });

  test('commitSale deducts stock, updates KPIs; reverseSale restores stock and KPIs', () async {
    final state = await _buildState();
    await state.loadStarterPack();

    final sugarBefore = state.items.firstWhere((i) => i.id == 1).stockBase;
    final lines = state.parseSaleInput('₹30 sugar, 450g toor dal ivvu');
    final sale = await state.commitSale(lines);

    expect(sale.totalPaise, 9300);
    expect(state.todaySalesPaise, 9300);
    // Starter pack prices: Sugar (4500-4000)*667/1000 = 334 paise;
    // Toor Dal (14000-12500)*450/1000 = 675 paise.
    expect(state.estimatedProfitPaise, 334 + 675);
    expect(state.items.firstWhere((i) => i.id == 1).stockBase, sugarBefore - 667);
    expect(state.items.firstWhere((i) => i.id == 2).stockBase, 8500 - 450);

    await state.reverseSale(sale.id);
    expect(state.todaySalesPaise, 0);
    expect(state.estimatedProfitPaise, 0);
    expect(state.items.firstWhere((i) => i.id == 1).stockBase, sugarBefore);
    expect(state.items.firstWhere((i) => i.id == 2).stockBase, 8500);
    expect(state.sales.single.isReversed, isTrue);
  });

  test('khata credit and payment update pending balance', () async {
    final state = await _buildState();
    await state.addKhataEntry(1, 'credit', 40000, 'Credit');
    await state.addKhataEntry(1, 'payment', 20000, 'Payment');
    expect(state.customerById(1).pendingBalancePaise, 20000);
    expect(state.totalOutstandingKhataPaise, 35000 + 20000);
  });

  test('offline queue keeps operations until backend acknowledges them', () async {
    final state = await _buildState(online: false);
    await state.loadStarterPack();
    await Future<void>.delayed(const Duration(milliseconds: 20));

    expect(state.syncEngine.manualOffline, isFalse);
    expect(state.syncEngine.pendingCount, 1);
    expect(state.syncEngine.status, SyncStatus.offline);

    await state.syncEngine.setManualOffline(true);
    expect(state.syncEngine.pendingCount, 1);

    // Bring the same queue online with a responsive backend.
    final onlineSync = SyncEngine(
      queue: state.syncEngine.queue,
      client: ServerpodClientProvider(
        baseUrl: 'http://test.local',
        httpClient: _fakeServer(online: true),
      ),
    );
    await onlineSync.init();
    await onlineSync.setManualOffline(false);
    expect(onlineSync.pendingCount, 0);
    expect(onlineSync.status, SyncStatus.synced);
  });
}
