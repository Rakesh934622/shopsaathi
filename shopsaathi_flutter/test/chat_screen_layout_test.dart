import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopsaathi_flutter/core/l10n/app_localizations.dart';
import 'package:shopsaathi_flutter/core/network/serverpod_client_provider.dart';
import 'package:shopsaathi_flutter/core/state/shop_state.dart';
import 'package:shopsaathi_flutter/features/chat/chat_screen.dart';
import 'package:shopsaathi_flutter/offline/local_db.dart';
import 'package:shopsaathi_flutter/offline/offline_queue.dart';
import 'package:shopsaathi_flutter/offline/sync_engine.dart';

void main() {
  testWidgets('chat chips fit a 360dp phone without overflow', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final sync = SyncEngine(
      queue: OfflineQueue(),
      client: ServerpodClientProvider(
        baseUrl: 'http://test.local',
        httpClient: MockClient((_) async => http.Response('{}', 503)),
      ),
    );
    final state = ShopState(db: LocalDb(), syncEngine: sync);
    await state.init();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: sync),
          ChangeNotifierProvider.value(value: state),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          supportedLocales: [Locale('en'), Locale('te'), Locale('hi')],
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: Scaffold(body: ChatScreen()),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byType(ActionChip), findsNWidgets(2));
    expect(find.textContaining('Supplier Bill'), findsOneWidget);
  });
}
