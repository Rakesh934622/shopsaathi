import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'core/network/serverpod_client_provider.dart';
import 'core/state/shop_state.dart';
import 'offline/local_db.dart';
import 'offline/offline_queue.dart';
import 'offline/sync_engine.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = LocalDb();
  final queue = OfflineQueue();
  final client = ServerpodClientProvider();
  final syncEngine = SyncEngine(queue: queue, client: client);
  final shopState = ShopState(db: db, syncEngine: syncEngine);
  await shopState.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: syncEngine),
        ChangeNotifierProvider.value(value: shopState),
      ],
      child: const ShopSaathiApp(),
    ),
  );
}
