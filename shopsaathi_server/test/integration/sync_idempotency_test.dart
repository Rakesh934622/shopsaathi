import 'package:test/test.dart';

void main() {
  group('Sync idempotency contract', () {
    test('Duplicate clientOpId is applied at most once', () {
      final applied = <String>{};
      final incomingOps = ['op-1', 'op-2', 'op-1', 'op-3', 'op-2'];
      final executed = <String>[];

      for (final id in incomingOps) {
        if (applied.add(id)) {
          executed.add(id);
        }
      }

      expect(executed, ['op-1', 'op-2', 'op-3']);
    });
  });
}
