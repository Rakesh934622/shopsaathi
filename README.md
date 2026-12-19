<p align="center">
  <img src="docs/assets/shopsaathi-banner.svg" alt="ShopSaathi Animated Banner" width="100%" />
</p>

<p align="center">
  <strong>Voice-first, photo-first digital assistant for neighborhood kirana stores.</strong><br/>
  Built with Flutter • Designed for speed at the counter • Safe by architecture.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-Material%203-0F766E?style=for-the-badge&logo=flutter&logoColor=white"/>
  <img alt="Languages" src="https://img.shields.io/badge/Languages-EN%20%7C%20తెలుగు%20%7C%20हिंदी-D97706?style=for-the-badge"/>
  <img alt="Mode" src="https://img.shields.io/badge/Sync-Offline--First-15803D?style=for-the-badge"/>
  <img alt="Tests" src="https://img.shields.io/badge/Tests-5%2F5%20Passing-0284C7?style=for-the-badge"/>
</p>

---

## Why ShopSaathi?

Neighborhood shopkeepers run busy counters without time for English menus, endless forms, or manual stock math.

> **Core Insight:** *If a shopkeeper can speak an order or snap a paper bill, they should be able to run their entire store.*

---

## How It Works

<p align="center">
  <img src="docs/assets/flow-animation.svg" alt="ShopSaathi Animated Data Flow" width="100%" />
</p>

```mermaid
flowchart LR
    A["Flutter Mobile App<br/>(Home • Chat • Khata • Stock • Settings)"] -->|HTTPS POST| B["Automation Layer<br/>(AI Parsing & Bill OCR)"]
    A -->|Offline Queue| C["Local Safety Store<br/>(Auto-sync on reconnect)"]
    B -->|Structured JSON| A
    B -->|Draft Only| D["Human Approval<br/>(Approve & Send)"]
```

---

## Key Capabilities

| Feature | How It Solves Real Store Problems |
| --- | --- |
| **Multilingual Voice & Chat** | Understands English, తెలుగు, हिंदी, and mixed speech (*"₹30 sugar ivvu, 450g toor dal"*). |
| **Exact Base-Unit Math** | Stores inventory in integer `g`, `ml`, and `pcs` and money in integer **paise**—zero rounding drift. |
| **Reverse-Rupee & Fractions** | Handles money-first sales (`₹30 sugar` → `600g`), fractions (`1/2 kg`, `1/4 kg`), colloquial terms (`pav`, `aadha kilo`), and bare counts (`5 eggs`). |
| **Snapshot Price Locking** | Updating a daily rate creates a new effective-dated price version—past bills never change. |
| **Append-Only Khata Ledger** | Logs every `+ Credit`, `- Payment` (`Cash`/`UPI`), and reversal transparently; balance is always computed from history. |
| **Promise-to-Pay Tracking** | Extracts intent and dates from customer replies (e.g., *"Repu morning istha anna"* → `Promised: Tomorrow`) and respects `STOP` opt-outs. |
| **Human-in-the-Loop Safety** | Outbound reminders and supplier restock orders **never** send automatically—every draft waits for `Approve & Send`. |
| **5-Second Undo & OCR Fallback** | One-tap `UNDO` reverses sales and restores stock via ledger reversals. Failures protect stock data safely. |
| **Starter Kirana Pack** | Loads 25 everyday kirana items with localized names and voice aliases in one tap. |
| **Responsive & Minimal UI** | Clean Material 3 design that scales smoothly across narrow phones, standard Android devices, tablets, and web demos. |

---

## App Structure (5 Focused Screens)

| Screen | Purpose |
| --- | --- |
| **Home** | 10-second closing check: Today's Sales, Estimated Profit, Total Khata Due, Promised-to-Pay, Low-Stock Alerts, and Price-Locked Bills. |
| **Chat** | Telegram-style feed with Mic simulator, quick order chips, Supplier Bill OCR confirmation, unmatched top-3 picker, and `Approve & Send` cards. |
| **Khata** | Customer cards with masked contact info, sortable dues, `+ Add Credit` / `- Record Payment`, append-only timeline, and reply simulation. |
| **Stock** | Searchable live inventory in friendly units (`kg`/`L`/`pcs`), price editor with decimal support, price history, and manual stock adjustments. |
| **Settings** | Runtime language switcher, Offline Mode simulator, Auto-confirm toggle, encrypted sync status, Starter Pack loader, and Demo Reset. |

---

## Project Layout

```text
lib/
├── data/
│   └── starter_pack.dart      # 25 localized kirana items & demo seed data
├── l10n/
│   └── app_strings.dart       # EN / తెలుగు / हिंदी strings, ₹ formatter & phone masking
├── models/
│   └── shop_models.dart       # Immutable sales, prices, movements, khata & drafts
├── screens/
│   ├── home_screen.dart       # Closing dashboard & low-stock overview
│   ├── chat_screen.dart       # Voice/text orders, OCR cards & approvals
│   ├── khata_screen.dart      # Append-only credit ledger
│   ├── stock_screen.dart      # Live inventory & versioned pricing
│   └── settings_screen.dart   # Language, offline toggle & privacy status
├── services/
│   ├── n8n_service.dart       # Timeout-safe automation client
│   └── nlp_parser.dart        # Multilingual parser, fractions & reverse-₹ math
├── state/
│   └── shop_store.dart        # Central ChangeNotifier state, undo & sync queue
├── theme/
│   └── app_theme.dart         # High-contrast Material 3 design system
└── main.dart                  # Responsive 5-tab shell & undo banner
```

---

## Privacy & Data Safety

- **No secrets in README or UI:** Configure your own automation webhook endpoint locally inside your private environment (`lib/services/n8n_service.dart`). Never commit API keys, credentials, or production tokens.
- **Masked customer contacts:** Phone numbers displayed in the app are automatically masked (e.g., `•••• ••1223`).
- **Local-first protection:** If connectivity drops or an upstream service returns an error, stock and ledger data stay protected locally.

---

## Quick Start

### Prerequisites
- Flutter SDK installed and configured
- An Android device/emulator or Chrome for web preview

### Run Locally
```powershell
flutter pub get
flutter devices
flutter run
```

For a quick web preview:
```powershell
flutter run -d chrome
```

### Run Automated Tests
```powershell
flutter test --no-pub
```

Current test suite covers:
- Reverse-rupee & fractional weight math
- Bare item counts, fractions (`1/2 kg`), and reversed payment phrasing
- Effective-dated price locking
- Automation service JSON request/response parsing
- 5-tab responsive navigation rendering

---

## Tip for Windows Developers

If your workspace sits inside a cloud-synced folder (such as OneDrive), Android builds may encounter file locks inside `build/`. Keeping the project in a non-synced local path (for example `C:\dev\shopsaathi`) yields significantly faster and cleaner builds.

---

<p align="center">
  Built with care for neighborhood kirana stores • <strong>ShopSaathi</strong>
</p>
