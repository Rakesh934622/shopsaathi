import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/l10n/app_localizations.dart';
import 'sync_engine.dart';

class SyncStatusBanner extends StatelessWidget {
  const SyncStatusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sync = context.watch<SyncEngine>();

    final (color, icon, label) = switch (sync.status) {
      SyncStatus.offline => (Colors.orange.shade800, Icons.cloud_off, l10n.offlineStatus),
      SyncStatus.syncing => (Colors.blue.shade700, Icons.sync, l10n.syncingStatus),
      SyncStatus.synced => (Colors.green.shade700, Icons.cloud_done, l10n.syncedStatus),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            sync.pendingCount > 0
                ? '$label • ${l10n.pendingItems(sync.pendingCount)}'
                : label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
