# ShopSaathi API & Webhook Contracts

## Serverpod Endpoints (`/api`)
- `onboarding.loadStarterPack(shopId)` → seeds 25 kirana items with EN/TE/HI names, aliases, and initial prices.
- `pricing.updatePrice(itemId, sellPerKgOrUnitPaise, costPerKgOrUnitPaise)` → appends effective-dated `ItemPrice`.
- `voice.parseAndResolve(shopId, transcriptOrAudioBase64, language)` → calls n8n `W1`, resolves quantities via `QuantityResolver` + `PricingService`, returns `ParsedSaleIntent`.
- `sale.commitSale(shopId, lines, paymentMode, customerId?, clientOpId?)` → creates `Sale`, `SaleLine` snapshots, `StockMovement`s, and optional `KhataEntry`.
- `sale.reverseSale(saleId)` → creates reversing `Sale`, `StockMovement`s, and `KhataEntry`.
- `khata.addCredit / recordPayment(customerId, amountPaise, note?, clientOpId?)` → appends `KhataEntry`.
- `reminder.draftReminder(customerId)` / `approveAndSend(draftId, editedText?)` → calls n8n `W3`, sends only after approval.
- `supplierBill.submitPhoto(shopId, imageBase64)` / `confirmStockIn(billId, lines)` → calls n8n `W2`, creates `stock_in` movements on confirm.
- `sync.applyOps(shopId, ops[])` → idempotent replay keyed by `clientOpId`.

## n8n Webhook Payloads
- **W1 (`POST /webhook/w1-voice-intent`)**: `{ "shopId": 1, "language": "te", "transcript": "₹30 sugar ivvu, 450g toor dal ivvu" }` → `{ "items": [{ "rawName": "sugar", "amountRs": 30 }, { "rawName": "toor dal", "qty": 450, "unit": "g" }], "confidence": 0.94 }`
- **W2 (`POST /webhook/w2-bill-ocr`)**: `{ "shopId": 1, "billId": 12, "imageBase64": "..." }` → `{ "lines": [{ "rawName": "Sugar", "qty": 20, "unit": "kg", "rateRs": 42 }], "confidence": 0.89 }`
- **W4 (`POST /webhook/w4-whatsapp-reply`)**: WhatsApp Cloud API inbound payload → calls Serverpod `webhook.onWhatsAppReply` with HMAC-SHA256 signature.
