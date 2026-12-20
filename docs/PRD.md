# ShopSaathi – Product Requirements Document (Summary Reference)

See the source PRD PDF for full tables. Key specifications implemented in this repository:
- **Product:** Voice-first, photo-first digital assistant for kirana shopkeepers (`Sri Lakshmi Kirana Store`, owner `Raju garu`).
- **Languages:** English (`en`), తెలుగు (`te`), हिंदी (`hi`) — runtime switchable UI + AI/WhatsApp.
- **Data Integrity:** Money in integer **paise**, stock in integer **base units** (`g`, `ml`, `pcs`), effective-dated `ItemPrice`, `SaleLine` price/cost snapshots, append-only `KhataEntry` and `StockMovement`, idempotent `SyncOp`.
- **Human-in-the-loop:** AI (n8n) only extracts intent; Serverpod performs all math; outbound WhatsApp messages and Supplier Bill stock-in require explicit shopkeeper approval.
