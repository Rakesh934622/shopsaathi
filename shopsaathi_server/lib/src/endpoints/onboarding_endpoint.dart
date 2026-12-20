import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../seed/starter_kirana_pack.dart';

class OnboardingEndpoint extends Endpoint {
  /// Creates a shop (if needed) and seeds the 25-item Starter Kirana Pack.
  Future<Shop> loadStarterPack(
    Session session, {
    required String shopName,
    required String ownerName,
    required String language,
  }) async {
    final now = DateTime.now().toUtc();
    var shop = await Shop.db.findFirstRow(
      session,
      where: (t) => t.name.equals(shopName),
    );
    if (shop == null) {
      shop = await Shop.db.insertRow(
        session,
        Shop(
          name: shopName,
          ownerName: ownerName,
          language: language,
          timezone: 'Asia/Kolkata',
          createdAt: now,
        ),
      );
    }

    final existingItems = await Item.db.find(
      session,
      where: (t) => t.shopId.equals(shop!.id!),
    );
    if (existingItems.isNotEmpty) return shop;

    for (final seed in starterKiranaPack) {
      final item = await Item.db.insertRow(
        session,
        Item(
          shopId: shop.id!,
          nameEn: seed.nameEn,
          nameTe: seed.nameTe,
          nameHi: seed.nameHi,
          aliases: seed.aliases,
          baseUnit: seed.baseUnit,
          lowStockThresholdBase: seed.lowStockThresholdBase,
          archived: false,
          updatedAt: now,
        ),
      );
      await ItemPrice.db.insertRow(
        session,
        ItemPrice(
          itemId: item.id!,
          sellPricePerUnitPaise: seed.sellPricePerUnitPaise,
          costPricePerUnitPaise: seed.costPricePerUnitPaise,
          effectiveFrom: now,
          createdBy: ownerName,
        ),
      );
    }
    return shop;
  }
}
