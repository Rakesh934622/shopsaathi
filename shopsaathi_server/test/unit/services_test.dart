import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:test/test.dart';
import 'package:shopsaathi_server/src/auth/auth_handler.dart';
import 'package:shopsaathi_server/src/services/item_matcher.dart';
import 'package:shopsaathi_server/src/services/profit_service.dart';
import 'package:shopsaathi_server/src/services/quantity_resolver.dart';
import 'package:shopsaathi_server/src/services/stock_service.dart';
import 'package:shopsaathi_server/src/util/money.dart';
import 'package:shopsaathi_server/src/util/time_ist.dart';

void main() {
  group('Money', () {
    test('converts rupees to integer paise', () {
      expect(Money.rupeesToPaise(45), 4500);
      expect(Money.rupeesToPaise(45.5), 4550);
    });

    test('formats Indian grouping', () {
      expect(Money.formatInr(124500), '₹1,245');
      expect(Money.formatInr(124550), '₹1,245.50');
      expect(Money.formatInr(1124500), '₹11,245');
      expect(Money.formatInr(-3000), '-₹30');
    });
  });

  group('QuantityResolver validation', () {
    test('rejects non-positive amounts and quantities', () {
      expect(
        () => QuantityResolver.resolveFromMoney(
          amountPaise: 0,
          sellPricePerUnitPaise: 5000,
          costPricePerUnitPaise: 4000,
          baseUnit: 'g',
        ),
        throwsArgumentError,
      );
      expect(
        () => QuantityResolver.resolveFromQuantity(
          qtyBase: 0,
          sellPricePerUnitPaise: 5000,
          costPricePerUnitPaise: 4000,
          baseUnit: 'g',
        ),
        throwsArgumentError,
      );
      expect(
        () => QuantityResolver.resolveFromQuantity(
          qtyBase: 1,
          sellPricePerUnitPaise: 0,
          costPricePerUnitPaise: 4000,
          baseUnit: 'g',
        ),
        throwsArgumentError,
      );
    });

    test('piece units do not divide by 1000', () {
      final res = QuantityResolver.resolveFromQuantity(
        qtyBase: 3,
        sellPricePerUnitPaise: 3600,
        costPricePerUnitPaise: 3000,
        baseUnit: 'pcs',
      );
      expect(res.lineTotalPaise, 10800);
    });
  });

  group('StockService', () {
    test('sums movements and flags low stock', () {
      final now = DateTime.utc(2026, 12, 19);
      final movements = [
        StockMovementRecord(itemId: 1, deltaBase: 20000, reason: 'stock_in', createdAt: now),
        StockMovementRecord(itemId: 1, deltaBase: -600, reason: 'sale', createdAt: now),
        StockMovementRecord(itemId: 1, deltaBase: 600, reason: 'reversal', createdAt: now),
      ];
      expect(StockService.computeCurrentStock(1, movements), 20000);
      expect(StockService.isLowStock(5000, 5000), isTrue);
      expect(StockService.isLowStock(5001, 5000), isFalse);
    });
  });

  group('ProfitService', () {
    test('uses locked snapshots and skips reversed lines', () {
      final profit = ProfitService.computeEstimatedProfitPaise([
        SaleLineSnapshot(
          qtyBase: 450,
          baseUnit: 'g',
          unitPriceSnapshotPaise: 14000,
          costPriceSnapshotPaise: 12500,
        ),
        SaleLineSnapshot(
          qtyBase: 2,
          baseUnit: 'pcs',
          unitPriceSnapshotPaise: 3600,
          costPriceSnapshotPaise: 3000,
        ),
        SaleLineSnapshot(
          qtyBase: 600,
          baseUnit: 'g',
          unitPriceSnapshotPaise: 5000,
          costPriceSnapshotPaise: 4000,
          isReversed: true,
        ),
      ]);
      expect(profit, 675 + 1200);
    });
  });

  group('ItemMatcher', () {
    const catalog = [
      MatchableItem(
        id: 1,
        nameEn: 'Sugar',
        nameTe: 'చక్కెర',
        nameHi: 'चीनी',
        aliases: ['sugar', 'chakkera', 'cheeni'],
        baseUnit: 'g',
      ),
      MatchableItem(
        id: 2,
        nameEn: 'Toor Dal',
        nameTe: 'కందిపప్పు',
        nameHi: 'तूर दाल',
        aliases: ['toor dal', 'kandipappu', 'arhar'],
        baseUnit: 'g',
      ),
    ];

    test('matches aliases with high confidence', () {
      final match = ItemMatcher.match('chakkera', catalog);
      expect(match.matchedItem?.id, 1);
      expect(match.confidence, 1.0);
    });

    test('returns suggestions for unknown items', () {
      final match = ItemMatcher.match('xyzzy', catalog);
      expect(match.matchedItem, isNull);
      expect(match.topSuggestions, isNotEmpty);
    });
  });

  group('WebhookAuth', () {
    test('accepts valid sha256 signature and rejects tampered payload', () {
      const payload = '{"shopId":1}';
      const secret = 'test-secret';
      final valid = 'sha256=${Hmac(sha256, utf8.encode(secret)).convert(utf8.encode(payload))}';
      expect(
        WebhookAuth.verifyHmacSignature(
          payload: payload,
          signatureHeader: valid,
          secret: secret,
        ),
        isTrue,
      );
      expect(
        WebhookAuth.verifyHmacSignature(
          payload: '{"shopId":2}',
          signatureHeader: valid,
          secret: secret,
        ),
        isFalse,
      );
      expect(
        WebhookAuth.verifyHmacSignature(
          payload: payload,
          signatureHeader: valid,
          secret: '',
        ),
        isFalse,
      );
    });
  });

  group('TimeIst', () {
    test('promise badge labels', () {
      final nowUtc = DateTime.utc(2026, 12, 19, 10, 0); // 3:30 PM IST
      expect(TimeIst.promiseBadgeLabel(DateTime.utc(2026, 12, 19), nowUtc: nowUtc), 'Promised: Today');
      expect(TimeIst.promiseBadgeLabel(DateTime.utc(2026, 12, 20), nowUtc: nowUtc), 'Promised: Tomorrow');
      expect(TimeIst.promiseBadgeLabel(DateTime.utc(2026, 12, 18), nowUtc: nowUtc), 'Promised: Overdue');
    });
  });
}
