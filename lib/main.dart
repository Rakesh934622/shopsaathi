import 'package:flutter/material.dart';

import 'l10n/app_strings.dart';
import 'screens/chat_screen.dart';
import 'screens/home_screen.dart';
import 'screens/khata_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/stock_screen.dart';
import 'state/shop_store.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ShopSaathiApp());
}

class ShopSaathiApp extends StatefulWidget {
  const ShopSaathiApp({super.key});

  @override
  State<ShopSaathiApp> createState() => _ShopSaathiAppState();
}

class _ShopSaathiAppState extends State<ShopSaathiApp> {
  final ShopStore _store = ShopStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        return MaterialApp(
          title: 'ShopSaathi',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: MainShell(store: _store),
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  final ShopStore store;
  const MainShell({super.key, required this.store});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 1; // Chat-first default per synopsis & PRD

  void _cycleLanguage() {
    const langs = AppLanguage.values;
    final nextIdx = (langs.indexOf(widget.store.language) + 1) % langs.length;
    widget.store.setLanguage(langs[nextIdx]);
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    final undo = store.activeUndo;

    final pages = [
      HomeScreen(
        store: store,
        onNavigateTab: (idx) => setState(() => _currentIndex = idx),
      ),
      ChatScreen(store: store),
      KhataScreen(
        store: store,
        onOpenChat: () => setState(() => _currentIndex = 1),
      ),
      StockScreen(store: store),
      SettingsScreen(store: store),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(store.tr('appName')),
            Text(
              store.tr('shopSubtitle'),
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w400,
                color: Color(0xFFCCFBF1),
              ),
            ),
          ],
        ),
        actions: [
          // Live Sync / Offline Status Pill
          InkWell(
            onTap: () => store.toggleOffline(!store.isOffline),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: store.isOffline
                    ? AppTheme.accent
                    : Colors.white.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    store.isOffline
                        ? Icons.cloud_off_rounded
                        : store.isSyncing
                            ? Icons.sync_rounded
                            : Icons.cloud_done_rounded,
                    size: 15,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    store.isOffline
                        ? '${store.tr('offline')}${store.pendingSyncCount > 0 ? ' (${store.pendingSyncCount})' : ''}'
                        : store.isSyncing
                            ? store.tr('syncing')
                            : store.tr('synced'),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // 1-tap Runtime Language Switcher
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ActionChip(
              label: Text(
                store.language.shortLabel,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primaryDark,
                ),
              ),
              backgroundColor: Colors.white,
              side: BorderSide.none,
              visualDensity: VisualDensity.compact,
              onPressed: _cycleLanguage,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (undo != null)
            Material(
              color: const Color(0xFF0F172A),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_rounded,
                        color: Color(0xFF4ADE80), size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        undo.message,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => store.undoSale(undo.saleId),
                      child: Text(
                        store.tr('undo'),
                        style: const TextStyle(
                          color: Color(0xFFFBBF24),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: pages[_currentIndex],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: store.tr('navHome'),
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: store.pendingDrafts.isNotEmpty,
              label: Text('${store.pendingDrafts.length}'),
              child: const Icon(Icons.chat_bubble_outline_rounded),
            ),
            selectedIcon: const Icon(Icons.chat_bubble_rounded),
            label: store.tr('navChat'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book_rounded),
            label: store.tr('navKhata'),
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: store.lowStockItems.isNotEmpty,
              label: Text('${store.lowStockItems.length}'),
              child: const Icon(Icons.inventory_2_outlined),
            ),
            selectedIcon: const Icon(Icons.inventory_2_rounded),
            label: store.tr('navStock'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded),
            label: store.tr('navSettings'),
          ),
        ],
      ),
    );
  }
}
