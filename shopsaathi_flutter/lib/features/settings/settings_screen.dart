import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/state/shop_state.dart';
import '../../offline/sync_engine.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = context.watch<ShopState>();
    final sync = context.watch<SyncEngine>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.chooseLanguage, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'te', label: Text('తెలుగు')),
            ButtonSegment(value: 'hi', label: Text('हिंदी')),
            ButtonSegment(value: 'en', label: Text('English')),
          ],
          selected: {state.langCode},
          onSelectionChanged: (sel) => state.setLocale(sel.first),
        ),
        const SizedBox(height: 20),
        SwitchListTile(
          title: Text(l10n.simulateOffline),
          subtitle: Text(sync.manualOffline ? l10n.offlineStatus : l10n.syncedStatus),
          value: sync.manualOffline,
          onChanged: (v) => sync.setManualOffline(v),
        ),
        SwitchListTile(
          title: Text(l10n.autoConfirmHighConfidence),
          value: state.autoConfirmHighConfidence,
          onChanged: (v) => state.setAutoConfirm(v),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () async {
            await state.loadStarterPack();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.starterPackLoaded)),
              );
            }
          },
          icon: const Icon(Icons.refresh),
          label: Text(l10n.loadStarterPack),
        ),
      ],
    );
  }
}
