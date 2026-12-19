import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import '../state/shop_store.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  final ShopStore store;
  const SettingsScreen({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Runtime Language Switcher
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.tr('language'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppLanguage.values.map((lang) {
                    return ChoiceChip(
                      label: Text(lang.label),
                      selected: store.language == lang,
                      onSelected: (_) => store.setLanguage(lang),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Offline Mode & Auto-confirm toggles
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: Text(
                  store.tr('offlineModeSim'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                subtitle: Text(
                  store.tr('offlineModeDesc'),
                  style: const TextStyle(fontSize: 13),
                ),
                value: store.isOffline,
                onChanged: store.toggleOffline,
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: Text(
                  store.tr('autoConfirm'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                subtitle: Text(
                  store.tr('autoConfirmDesc'),
                  style: const TextStyle(fontSize: 13),
                ),
                value: store.autoConfirmHighConfidence,
                onChanged: store.setAutoConfirm,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Privacy & Sync Status (no internal URLs, keys, or code exposed)
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.verified_user_outlined,
                      size: 18,
                      color: AppTheme.success,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        store.isOffline
                            ? store.tr('offline')
                            : 'Encrypted Cloud Sync Active',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    if (store.pendingSyncCount > 0 && !store.isOffline)
                      TextButton(
                        onPressed: store.syncAllPending,
                        child: Text(store.tr('syncNow')),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${store.pendingSyncCount} ${store.tr('pendingSuffix')} • Customer numbers & endpoints are masked for privacy.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Starter Pack & Reset Demo
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: store.loadStarterPackIfEmpty,
            icon: const Icon(Icons.inventory_2_outlined),
            label: Text(store.tr('starterPack')),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: AppTheme.danger),
            onPressed: store.loadDemoData,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(store.tr('resetDemo')),
          ),
        ),
      ],
    );
  }
}
