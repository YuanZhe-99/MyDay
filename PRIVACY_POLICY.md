# Privacy Policy

Thank you for using MyDay!!!!!. We take your privacy seriously. This privacy policy explains how the app handles your data.

## Data Collection

MyDay!!!!! does not collect, upload, or share any personal information. The app contains no analytics, advertising trackers, or data collection of any kind.

## Data Storage

All data you enter in the app — tasks, financial records, intimate life records, weight records, and settings — is stored locally on your device. Choose a custom local folder before setting up WebDAV sync (Desktop only).

## Network Access

MyDay!!!!! accesses the internet only in the following situations:

- **Exchange rate updates**: The app periodically fetches currency exchange rates from open.er-api.com to keep your multi-currency financial records up to date. Only the base currency code is sent in the request; no personal or financial data is transmitted.
- **WebDAV sync** sends data only to the WebDAV server you configure. The server check can create missing folders along the path you select and retry a temporary test file if locked. After confirmation, SQLite keeps the current records and history on this device. The server receives record changes and referenced images in a subfolder of the selected folder. These objects are readable by the server. Use HTTPS. Existing local and remote files are retained.
- **Bank logo fetching**: When you add a financial account with a bank association, the app may fetch the bank's logo from Google Favicon, Icon Horse, DuckDuckGo, or Clearbit using the bank's public website URL. No personal data is sent.

No other network communication takes place.

## Third-Party Services

The app uses the following third-party services:

- open.er-api.com — for currency exchange rates
- Google Favicon / Icon Horse / DuckDuckGo / Clearbit — for bank logo images

These services have their own privacy policies, which we encourage you to review. MyDay!!!!! only sends minimal, non-personal data (currency codes or public bank URLs) to these services.

## On-Device AI (optional, since 1.5.0)

The Todo, Finance, Weight and Intimacy pages can optionally show short summaries and suggestions written by the language model built into your device — Gemini Nano through Android AICore, or the model that is part of Apple Intelligence on iOS 26 and macOS 26 or later. This is off by default and runs only after you turn on "Use on-device AI" in Settings. It is not available on Windows.

- Everything the model does happens on your device. It is given only figures the app has already calculated: for Todo, today's and tomorrow's task titles, whether they are done and your recent habit completion rate; for Finance, monthly totals, category and subscription names and subscription costs, and on the Analysis page the totals of the period you are viewing; for Weight, your weight trend and measurements; for Intimacy, counts and averages, the names of your partners, toys and positions with their statistics (since 1.8.1), and your body measurements and estimated cycle phase. Notes, card numbers, security codes, bank names and locations are never given to it.

- On Android, the model is downloaded by the AICore system service from Google, and only when you tap Download in Settings. On Apple devices the model is part of Apple Intelligence and is managed by the system.

- Generated results stay on your device: they are neither synced, backed up nor exported, and you can clear them in Settings. No cloud model is used, including Apple's Private Cloud Compute.

- Optionally, you can download local models (Qwen3.5 0.8B/2B or Gemma 4 E2B, 4-bit) from Hugging Face, or, after a warning, a GGUF model you choose from a Hugging Face repository. Listing a repository, reading the start of a file and downloading reveal your IP address to Hugging Face, but send no app records. Files are checked against a SHA-256 pinned to a repository commit, stay on this device and are excluded from sync, backups and ZIP exports. Inference runs on your device's processor, on its GPU only if you turn that on, and sends no prompts to a server. Models are never downloaded automatically.

## Data Backup

Backups stay on this device and are excluded from WebDAV sync. The first backup saves your records and referenced images. Later backups store changes and reuse existing images. Keep the entire backups folder together when moving your history.

## Changes to This Policy

This privacy policy may be updated from time to time. Updated versions will be published within the app or on the relevant distribution channels.
