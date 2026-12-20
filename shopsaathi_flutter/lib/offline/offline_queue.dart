import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

class QueuedOp {
  final String clientOpId;
  final String opType; // 'sale', 'khata_credit', 'khata_payment', 'stock_in', 'price_update'
  final Map<String, dynamic> payload;
  final DateTime createdAt;

  const QueuedOp({
    required this.clientOpId,
    required this.opType,
    required this.payload,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'clientOpId': clientOpId,
        'opType': opType,
        'payload': payload,
        'createdAt': createdAt.toIso8601String(),
      };

  factory QueuedOp.fromJson(Map<String, dynamic> j) => QueuedOp(
        clientOpId: j['clientOpId'] as String,
        opType: j['opType'] as String,
        payload: Map<String, dynamic>.from(j['payload'] as Map),
        createdAt: DateTime.parse(j['createdAt'] as String),
      );
}

class OfflineQueue {
  static const _queueKey = 'shopsaathi_offline_queue_v1';
  final _uuid = const Uuid();

  Future<List<QueuedOp>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_queueKey);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => QueuedOp.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<QueuedOp> enqueue(String opType, Map<String, dynamic> payload) async {
    final ops = await loadAll();
    final op = QueuedOp(
      clientOpId: _uuid.v4(),
      opType: opType,
      payload: payload,
      createdAt: DateTime.now().toUtc(),
    );
    ops.add(op);
    await _save(ops);
    return op;
  }

  Future<void> removeByIds(Set<String> appliedIds) async {
    final ops = await loadAll();
    ops.removeWhere((o) => appliedIds.contains(o.clientOpId));
    await _save(ops);
  }

  Future<void> _save(List<QueuedOp> ops) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_queueKey, jsonEncode(ops.map((e) => e.toJson()).toList()));
  }
}
