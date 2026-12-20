import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

class ItemEndpoint extends Endpoint {
  Future<List<Item>> listItems(Session session, int shopId, {bool includeArchived = false}) async {
    return Item.db.find(
      session,
      where: (t) => includeArchived
          ? t.shopId.equals(shopId)
          : (t.shopId.equals(shopId) & t.archived.equals(false)),
      orderBy: (t) => t.nameEn,
    );
  }

  Future<Item> addItem(Session session, Item item) async {
    return Item.db.insertRow(session, item);
  }

  Future<Item> updateItem(Session session, Item item) async {
    return Item.db.updateRow(session, item);
  }

  Future<void> archiveItem(Session session, int itemId) async {
    final item = await Item.db.findById(session, itemId);
    if (item == null) return;
    item.archived = true;
    item.updatedAt = DateTime.now().toUtc();
    await Item.db.updateRow(session, item);
  }
}
