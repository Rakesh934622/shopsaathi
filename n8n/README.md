# ShopSaathi n8n AI Workflows

Import all JSON files in `workflows/` into n8n (`http://localhost:5678`).

## Workflows
1. `w1_voice_to_sale_intent.json` (`POST /webhook/w1-voice-intent`) — Extracts `{item, qty, unit}` or `{item, amountRs}` + `confidence` from EN/TE/HI or code-switched speech.
2. `w2_supplier_bill_ocr.json` (`POST /webhook/w2-supplier-bill-ocr`) — Extracts line items from supplier bill photos.
3. `w3_dues_reminder_draft.json` (`POST /webhook/w3-dues-reminder-draft`) — Drafts polite WhatsApp dues reminders in customer's language (never auto-sends).
4. `w4_whatsapp_reply_parser.json` (`POST /webhook/w4-whatsapp-reply`) — Extracts `{promiseDate, intent, confidence}` from inbound WhatsApp replies and calls Serverpod `webhook/onWhatsAppReply`.
5. `w5_low_stock_restock_draft.json` (`POST /webhook/w5-low-stock-restock`) — Drafts supplier restock message for approval.

## Required Credentials in n8n
- OpenAI / Gemini API Key (`OPENAI_API_KEY` or `GEMINI_API_KEY`)
- `N8N_WEBHOOK_SECRET` for signing callbacks to Serverpod
