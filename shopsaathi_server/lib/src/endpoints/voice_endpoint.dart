import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../services/item_matcher.dart';
import '../services/n8n_client.dart';
import '../services/pricing_service.dart';
import '../services/quantity_resolver.dart';
import '../services/unit_normalizer.dart';

class VoiceEndpoint extends Endpoint {
  final N8nClient _n8n = N8nClient();

  /// Calls n8n W1 to extract intent, then performs authoritative matching & pricing in Serverpod.
  Future<List<ParsedIntentLine>> parseAndResolve(
    Session session, {
    required int shopId,
    required String transcript,
    required String language,
  }) async {
    final w1 = await _n8n.postWebhook('w1-voice-intent', {
      'shopId': shopId,
      'language': language,
      'transcript': transcript,
    });

    final rawItems = (w1['items'] as List<dynamic>? ?? []);
    final catalog = await Item.db.find(
      session,
      where: (t) => t.shopId.equals(shopId) & t.archived.equals(false),
    );
    final matchable = catalog
        .map((i) => MatchableItem(
              id: i.id!,
              nameEn: i.nameEn,
              nameTe: i.nameTe,
              nameHi: i.nameHi,
              aliases: i.aliases,
              baseUnit: i.baseUnit,
            ))
        .toList();

    final now = DateTime.now().toUtc();
    final results = <ParsedIntentLine>[];

    for (final entry in rawItems) {
      final map = entry as Map<String, dynamic>;
      final rawName = (map['item'] ?? map['rawName'] ?? '').toString();
      final match = ItemMatcher.match(rawName, matchable);
      final matched = match.matchedItem;

      if (matched == null) {
        results.add(
          ParsedIntentLine(
            rawName: rawName,
            suggestions: match.topSuggestions.map((s) => s.nameEn).toList(),
            confidence: match.confidence,
            isReverseCalculated: false,
            needsDisambiguation: true,
          ),
        );
        continue;
      }

      final prices = await ItemPrice.db.find(
        session,
        where: (t) => t.itemId.equals(matched.id),
      );
      final activePrice = PricingService.getPriceAt(
        matched.id,
        now,
        prices
            .map((p) => EffectivePriceRecord(
                  itemId: p.itemId,
                  sellPricePerUnitPaise: p.sellPricePerUnitPaise,
                  costPricePerUnitPaise: p.costPricePerUnitPaise,
                  effectiveFrom: p.effectiveFrom,
                  createdBy: p.createdBy,
                ))
            .toList(),
      );

      if (activePrice == null) continue;

      final amountRs = map['amountRs'] as num?;
      if (amountRs != null) {
        final resolved = QuantityResolver.resolveFromMoney(
          amountPaise: (amountRs * 100).round(),
          sellPricePerUnitPaise: activePrice.sellPricePerUnitPaise,
          costPricePerUnitPaise: activePrice.costPricePerUnitPaise,
          baseUnit: matched.baseUnit,
        );
        results.add(
          ParsedIntentLine(
            rawName: rawName,
            matchedItemId: matched.id,
            matchedItemName: matched.nameEn,
            suggestions: const [],
            qtyBase: resolved.qtyBase,
            lineTotalPaise: resolved.lineTotalPaise,
            unitPricePaise: resolved.unitPriceSnapshotPaise,
            costPricePaise: resolved.costPriceSnapshotPaise,
            confidence: match.confidence,
            isReverseCalculated: true,
            needsDisambiguation: false,
          ),
        );
      } else {
        final qty = (map['qty'] as num?)?.toDouble() ?? 1.0;
        final unit = (map['unit'] ?? matched.baseUnit).toString();
        final norm = UnitNormalizer.normalize(qty, unit, expectedBaseUnit: matched.baseUnit);
        final qtyBase = norm?.qtyBase ?? qty.round();
        final resolved = QuantityResolver.resolveFromQuantity(
          qtyBase: qtyBase,
          sellPricePerUnitPaise: activePrice.sellPricePerUnitPaise,
          costPricePerUnitPaise: activePrice.costPricePerUnitPaise,
          baseUnit: matched.baseUnit,
        );
        results.add(
          ParsedIntentLine(
            rawName: rawName,
            matchedItemId: matched.id,
            matchedItemName: matched.nameEn,
            suggestions: const [],
            qtyBase: resolved.qtyBase,
            lineTotalPaise: resolved.lineTotalPaise,
            unitPricePaise: resolved.unitPriceSnapshotPaise,
            costPricePaise: resolved.costPriceSnapshotPaise,
            confidence: match.confidence,
            isReverseCalculated: false,
            needsDisambiguation: false,
          ),
        );
      }
    }
    return results;
  }
}
