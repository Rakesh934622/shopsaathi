import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../core/network/serverpod_client_provider.dart';
import 'offline_queue.dart';

enum SyncStatus { offline, syncing, synced }

class SyncEngine extends ChangeNotifier {
  final OfflineQueue queue;
  final ServerpodClientProvider client;

  SyncStatus _status = SyncStatus.synced;
  int _pendingCount = 0;
  bool _manualOffline = false;

  SyncEngine({required this.queue, required this.client});

  SyncStatus get status => _status;
  int get pendingCount => _pendingCount;
  bool get manualOffline => _manualOffline;

  Future<void> init() async {
    final ops = await queue.loadAll();
    _pendingCount = ops.length;
    _status = _manualOffline ? SyncStatus.offline : SyncStatus.synced;
    notifyListeners();
  }

  Future<void> setManualOffline(bool offline) async {
    _manualOffline = offline;
    if (offline) {
      _status = SyncStatus.offline;
      notifyListeners();
    } else {
      await syncNow();
    }
  }

  Future<void> enqueueAndTrySync(String opType, Map<String, dynamic> payload) async {
    await queue.enqueue(opType, payload);
    final ops = await queue.loadAll();
    _pendingCount = ops.length;
    if (_manualOffline) {
      _status = SyncStatus.offline;
      notifyListeners();
      return;
    }
    await syncNow();
  }

  Future<void> syncNow() async {
    if (_manualOffline) {
      _status = SyncStatus.offline;
      notifyListeners();
      return;
    }
    final ops = await queue.loadAll();
    _pendingCount = ops.length;
    if (ops.isEmpty) {
      _status = SyncStatus.synced;
      notifyListeners();
      return;
    }

    _status = SyncStatus.syncing;
    notifyListeners();

    final res = await client.postEndpoint('sync', 'applyOps', {
      'ops': ops
          .map((o) => {
                'shopId': 1,
                'clientOpId': o.clientOpId,
                'opType': o.opType,
                'payloadJson': jsonEncode(o.payload),
                'appliedAt': o.createdAt.toUtc().toIso8601String(),
              })
          .toList(),
    });

    final applied = res?['appliedIds'];
    if (applied is List) {
      final ids = applied.map((e) => e.toString()).toSet();
      await queue.removeByIds(ids);
      _pendingCount = (await queue.loadAll()).length;
      _status = _pendingCount == 0 ? SyncStatus.synced : SyncStatus.offline;
    } else {
      // Backend unreachable: keep queued operations so they replay on reconnect.
      _status = SyncStatus.offline;
    }
    notifyListeners();
  }
}
