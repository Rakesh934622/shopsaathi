import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/l10n/app_localizations.dart';
import 'core/router/app_router.dart';
import 'core/state/shop_state.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/onboarding_screen.dart';

class ShopSaathiApp extends StatelessWidget {
  const ShopSaathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ShopState>();

    return MaterialApp(
      title: 'ShopSaathi',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: state.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('te'),
        Locale('hi'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: state.onboarded ? const MainShell() : const OnboardingScreen(),
    );
  }
}
