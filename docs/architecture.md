# ShopSaathi Architecture

```
[Flutter App / Web Demo] <--HTTPS--> [Nginx] ---> [Serverpod API + DB (Postgres/Redis)]
      | (offline queue)                 |                    ^
      |                                 +---> [n8n AI Automation]
      |                                          |-- WhatsApp Cloud API (send/receive)
      +-- Mic / Camera                           |-- OCR / Vision LLM (W2)
                                                 +-- Speech-to-Text + Parsing LLM (W1, W3, W4, W5)
```

## Key Flows
1. **Voice Sale:** Flutter records audio/text → Serverpod `VoiceEndpoint` → n8n `W1` (STT + LLM intent JSON) → Serverpod `QuantityResolver` + `PricingService` (authoritative math) → Flutter confirmation card → `SaleEndpoint.commitSale` → `StockMovement` + `SaleLine` → 5-second Undo (`reverseSale`).
2. **Supplier Bill OCR:** Photo → `SupplierBillEndpoint` → n8n `W2` → structured lines → Flutter confirmation list → `StockMovement` (`stock_in`).
3. **WhatsApp Khata Reminder:** `ReminderEndpoint` → n8n `W3` drafts text in customer's language → Shopkeeper taps Approve → WhatsApp Cloud API → Customer replies → n8n `W4` parses promise date → `WebhookEndpoint` updates `Customer.promisedDate`.
4. **Offline Sync:** Local `OfflineQueue` persists operations with `clientOpId` (UUID) → `SyncEngine` replays in order to `SyncEndpoint` on reconnect.
