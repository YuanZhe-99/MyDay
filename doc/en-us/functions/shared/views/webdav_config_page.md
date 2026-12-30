# lib/shared/views/webdav_config_page.dart

`MyAppsReplicaPanel` handles server checking, source choice, confirmation, conflict review and approval after restore. `ReplicaSetupLabels` and `ReplicaErrorLabels` localize stages and private error messages. Only a bound, unpaused workspace can run automatic sync. Before setup, a saved account permits connection checks and reviewed setup. An unfinished upload or conflict can be recovered manually at its original destination.

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| `WebDAVConfigPage({super.key})` | constructor (`WebDAVConfigPage`) | B | Create a WebDAV config page instance. |
| `createState` | method (`WebDAVConfigPage`) | B | Create the mutable state object for this widget. |
| `initState` | method (`_WebDAVConfigPageState`) | B | Register the sync-status listener and load the saved config. |
| `_refreshSyncStatus` | method (`_WebDAVConfigPageState`) | B | Trigger a rebuild when background sync status changes. |
| `_loadConfig` | method (`_WebDAVConfigPageState`) | B | Load the saved WebDAV config into the text controllers. |
| `dispose` | method (`_WebDAVConfigPageState`) | B | Unregister the listener and dispose the text controllers. |
| `_currentConfig` | getter (`_WebDAVConfigPageState`) | B | Build a `WebDAVConfig` from the current form fields. |
| [`_saveConfig`](#saveconfig) | method (`_WebDAVConfigPageState`) | A | Save the form as the WebDAV config, triggering an immediate sync if newly fully configured. |
| `_testConnection` | method (`_WebDAVConfigPageState`) | B | Test connectivity with the current form values. |
| [`_syncNow`](#syncnow) | method (`_WebDAVConfigPageState`) | A | Run a manual sync, routing conflicts through `SyncConflictDialog` and `finalizePendingSync`. |
| [`_showSyncResult`](#showsyncresult) | method (`_WebDAVConfigPageState`) | A | Present a non-conflict sync result as a dialog or snackbar depending on outcome. |
| `_progressText` | method (`_WebDAVConfigPageState`) | B | Map a `SyncProgress` phase to a localized status line. |
| `_showSyncDialog` | method (`_WebDAVConfigPageState`) | B | Show a scrollable dialog for a long sync message. |
| `_disconnect` | method (`_WebDAVConfigPageState`) | B | Clear the saved WebDAV config and reset the form. |
| `_fillNextcloud` | method (`_WebDAVConfigPageState`) | B | Fill the server URL/path fields with a Nextcloud WebDAV preset. |
| `build` | method (`_WebDAVConfigPageState`) | B | Build the WebDAV config page's widget subtree for the current state. |

The declaration table covers 19 entries. In narrow panes the preset label can wrap and the connection actions stack vertically.

## Documentation

### `Future<void> _saveConfig()` <a id="saveconfig"></a>
- **Kind:** method of `_WebDAVConfigPageState`
- **Source:** `lib/shared/views/webdav_config_page.dart` (line 114)
- **Purpose:** Persist the current form as the WebDAV config, and if the freshly saved config is
  both fully configured and has auto-sync on, immediately kick off a background sync rather than
  waiting for the next auto-sync trigger.
- **Inputs:** None (reads `_currentConfig`, built from the form controllers and `_autoSync`).
- **Returns:** `Future<void>`.
- **Side effects:** Writes `webdav_config.json` via `WebDAVService.saveConfig`; updates
  `_isConfigured`; may call `AutoSyncService.instance.requestSyncNow()`; shows a confirmation
  snackbar.
- **Algorithm:**
  1. Build `config` from `_currentConfig` and save it via `WebDAVService.saveConfig(config)`.
  2. If still mounted (v1.5.2; the save above is async), update `_isConfigured` from
     `config.isConfigured`.
  3. If `config.isConfigured && config.autoSync`, call
     `AutoSyncService.instance.requestSyncNow()` to trigger sync immediately instead of waiting for
     the next periodic/resume/debounce trigger.
  4. If still mounted, show a "config saved" snackbar.
- **Usage:**
  ```dart
  Expanded(
    child: FilledButton(
      onPressed: _saveConfig,
      child: Text(AppLocalizations.of(context)!.commonSave),
    ),
  ),
  ```
- **Notes:** Step 3 is the concrete implementation of the "saving/enabling a fully configured
  auto-sync WebDAV setup" trigger listed in
  [WebDAV Sync](../../../sync.md#auto-sync-triggers) — without it, the first sync after initial
  setup would have to wait for app start/resume/the 15-minute timer/a 30-second save-debounce
  instead of running right away.

### `Future<void> _syncNow()` <a id="syncnow"></a>

After privacy approval, synchronize the bound library under a wake lock. Pending operations from the file engine require the separate manual recovery action. Refresh state after recovery and leave conflicts for explicit review.

### `Future<void> _showSyncResult(SyncResult result)` <a id="showsyncresult"></a>

Show the result, including any image warnings. Conflicts are reviewed separately.

### Sync status <a id="syncstatustext"></a>

`MyAppsWebDavStatus` reads `AutoSyncService.instance.status`. It prioritizes conflicts, uncertain uploads and pending edits while retaining the last successful time. A future retry is shown in local time when automatic sync is enabled and authorized.

## Related pages

- [WebDAV Sync](../../../sync.md) — the full 10-step sync flow, auto-sync triggers, retry/heartbeat/
  wake-lock rules, and recovery controls.
- [Sync Walkthrough](../../../examples/sync-walkthrough.md) — a worked cross-module conflict that
  resolves through this page's `SyncConflictDialog` and `_syncNow`'s finalize path.
- [`WebDAVService`](../services/webdav_service.md) — the service behind every network call this page
  makes.
- [`sync_conflict_dialog.md`](../widgets/sync_conflict_dialog.md) — the conflict-resolution dialog
  shown by `_syncNow`.

## Navigation-bar padding (1.6.1)

With the Expressive bottom bar floating over the page (see [../../../adaptive-layout.md](../../../adaptive-layout.md)), the `ListView` passes its explicit padding through `navBarAwarePadding(context, ...)` so the last content can scroll above the bar. The page's main lists have no explicit padding, so Flutter applies the bar's inset to them itself.


Current integration uses MyApps-AI v0.6.2, explicit platform injection, the shared source router and the unified settings skeleton. WebDAV entry points require device-local notice acknowledgement before any network request; see [sync.md](../../../sync.md).
