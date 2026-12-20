# ShopSaathi

**Talk, snap, tap. Your shop runs itself.**

Voice-first, photo-first digital assistant for kirana shopkeepers in **English**, **తెలుగు (Telugu)**, and **हिंदी (Hindi)**.

## Architecture
- **`shopsaathi_flutter/`**: Flutter mobile & web demo app (3-language UI, voice/photo capture, offline queue with idempotent sync).
- **`shopsaathi_server/`**: Serverpod backend (authoritative ledger: locked effective-dated prices, exact integer base-unit stock `g`/`ml`/`pcs`, append-only khata, integer paise money, sync API).
- **`shopsaathi_client/`**: Generated Serverpod Dart client used by Flutter.
- **`n8n/`**: AI automation workflows (`W1` Voice → Sale Intent, `W2` Supplier Bill OCR, `W3` Dues Reminder Draft, `W4` WhatsApp Reply Parser, `W5` Low-Stock Restock Draft).
- **`nginx/`**: Reverse proxy routing (`/`, `/api`, `/n8n`, `/webhook`) and rate limiting.

## Core Design Rules
1. **AI only extracts intent** — Serverpod performs all price, stock, and ledger arithmetic.
2. **Human-in-the-loop** — Nothing is sent to customers on WhatsApp or committed to stock-in without shopkeeper approval.
3. **Immutable / Append-only** — Sales, stock movements, and khata entries are never edited or deleted; corrections use reversing entries.
4. **Offline-first** — Core actions queue locally with `clientOpId` idempotency keys and auto-sync on reconnect.

## Quick Start (Development)
```bash
cp .env.example .env
make up        # docker compose up -d --build
make seed      # seeds the demo shop via the Serverpod API
make test      # Serverpod unit tests + Flutter tests
```
Generated Serverpod protocol code, client code, Flutter localizations and the initial migration are committed, so `make gen` is only needed after changing models/endpoints or ARB files:
```bash
dart pub global activate serverpod_cli 2.9.6
make gen
```

### Run the Flutter web demo locally
```bash
cd shopsaathi_flutter
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8080
```
If the backend is not reachable, the app still runs in local demo mode; queued operations stay pending until `/sync/applyOps` acknowledges them.

## Testing
```bash
cd shopsaathi_server && dart analyze && dart test
cd shopsaathi_client && dart analyze
cd shopsaathi_flutter && flutter analyze && flutter test
```
- Server tests cover price locking, reverse quantity math, append-only khata/reversals, stock, profit, matching, HMAC auth and IST promise badges.
- Flutter tests cover Indian currency/unit formatting, voice/text sale parsing, price updates, stock deduction/5-second undo, khata balances and offline queue replay.

## Deploy to a Server (Docker Compose + Nginx)
Target: a Linux VPS with Docker Engine + Compose plugin, ports 80/443 open.

1. **Build the Flutter web bundle** (do this on the server or build locally and copy `build/web`):
   ```bash
   cd shopsaathi_flutter
   flutter pub get
   flutter build web --release --dart-define=API_BASE_URL=https://YOUR_DOMAIN/api
   cd ..
   ```
   `API_BASE_URL` must be the public origin + `/api` because Nginx strips `/api/` and proxies to Serverpod.

2. **Configure secrets**:
   ```bash
   cp .env.example .env
   ```
   Edit `.env` and replace every `change_me_*` value (Postgres password, Redis password, `SERVERPOD_SERVICE_SECRET`, `N8N_ENCRYPTION_KEY`, `N8N_WEBHOOK_SECRET`) and add real `OPENAI_API_KEY` / `GEMINI_API_KEY` and WhatsApp Cloud credentials. `docker-compose.yml` maps `POSTGRES_PASSWORD` and `REDIS_PASSWORD` into the `SERVERPOD_DATABASE_PASSWORD` / `SERVERPOD_REDIS_PASSWORD` variables the Serverpod container expects at runtime.

3. **Start the stack**:
   ```bash
   docker compose up -d --build
   ```
   - `serverpod` runs with `--mode=production --apply-migrations`, so the Postgres schema from `shopsaathi_server/migrations/` is created on first boot.
   - Check health: `docker compose ps` and `curl http://localhost:8080/` (should print `OK ...`).
   - `nginx` serves the Flutter bundle on port 80, proxies `/api/` to Serverpod and `/webhook/` to n8n.

4. **Import and activate n8n workflows**:
   ```bash
   bash scripts/import_n8n.sh
   ```
   Then open n8n (`http://SERVER_IP:5678`, or `/n8n/` through Nginx), add the OpenAI credential used by the HTTP Request nodes, verify the `OPENAI_API_KEY` env is set, and check that W1–W5 show as Active.

5. **Seed demo data**:
   ```bash
   API_URL=http://localhost:8080 bash scripts/seed_demo_data.sh
   ```
   The Flutter app can also load the Starter Kirana Pack itself from the onboarding screen.

6. **HTTPS (recommended for production)**: Put real certificates in `nginx/certs/` and add a `listen 443 ssl` server block in `nginx/conf.d/app.conf` (the mount already exists in `docker-compose.yml`), or terminate TLS at a cloud load balancer / Cloudflare in front of port 80. Rebuild the Flutter web app with the matching `https://.../api` URL.

7. **Backups**: `bash scripts/backup_db.sh` writes timestamped SQL dumps into `./backups/`.

### Updating a deployment
```bash
git pull   # or copy the new source
cd shopsaathi_flutter && flutter build web --release --dart-define=API_BASE_URL=https://YOUR_DOMAIN/api && cd ..
docker compose up -d --build
```
If you changed Serverpod models/endpoints, regenerate and commit `make gen` plus a new migration (`cd shopsaathi_server && serverpod create-migration`) before rebuilding.

See [docs/demo-script.md](docs/demo-script.md) for the 3-minute judge walkthrough.
