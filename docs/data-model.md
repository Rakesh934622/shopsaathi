# ShopSaathi Data Model (Serverpod)

- **Shop**: `id, name, owner, language, timezone` (tenant boundary, default `Asia/Kolkata`)
- **Item**: `id, shopId, nameEn, nameTe, nameHi, aliases[], baseUnit (g|ml|pcs), lowStockThreshold, archived`
- **ItemPrice**: `id, itemId, sellPricePerBaseUnitPaise, costPricePerBaseUnitPaise, effectiveFrom, createdBy` (effective-dated; never updated in place)
- **Sale**: `id, shopId, createdAt, source (voice|manual|sync), customerId?, paymentMode (cash|credit), reversedBySaleId?` (immutable)
- **SaleLine**: `id, saleId, itemId, qtyBase, unitPriceSnapshotPaise, costPriceSnapshotPaise, lineTotalPaise` (price-locked snapshot)
- **StockMovement**: `id, itemId, deltaBase, reason (sale|stock_in|adjust|reversal), refId, createdAt` (current stock = `SUM(deltaBase)`)
- **Customer**: `id, shopId, name, phone, nickname?, language, promisedDate?, optedOut`
- **KhataEntry**: `id, customerId, type (credit|payment|reversal), amountPaise, refSaleId?, createdAt, note` (append-only; pending balance = `SUM(credit) - SUM(payment) - reversals`)
- **SupplierBill**: `id, shopId, imageUrl, ocrJson, status (pending|confirmed|rejected), confirmedAt?`
- **MessageDraft**: `id, shopId, customerId?, supplierId?, kind (dues_reminder|restock), text, language, status (draft|approved|sent|failed|discarded), approvedAt?`
- **WhatsAppInbound**: `id, customerId, rawText, parsedPromiseDate?, intent, confidence, receivedAt`
- **SyncOp**: `id, shopId, clientOpId (unique), opType, payloadJson, appliedAt`
