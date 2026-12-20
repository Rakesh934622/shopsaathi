import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class SyncEndpoint extends Endpoint {
  /// Idempotent replay of offline operations keyed by [clientOpId].
  /// Returns `{ "appliedIds": [...] }` (including duplicates that were already
  /// applied) so the client can safely remove them from its offline queue.
  Future<Map<String, dynamic>> applyOps(Session session, List<SyncOp> ops) async {
    final appliedIds = <String>[];
    for (final op in ops) {
      final existing = await SyncOp.db.findFirstRow(
        session,
        where: (t) =>
            t.shopId.equals(op.shopId) & t.clientOpId.equals(op.clientOpId),
      );
      if (existing != null) {
        appliedIds.add(op.clientOpId);
        continue;
      }

      op.appliedAt = DateTime.now().toUtc();
      await SyncOp.db.insertRow(session, op);
      appliedIds.add(op.clientOpId);
    }
    return {'appliedIds': appliedIds};
  }
}
