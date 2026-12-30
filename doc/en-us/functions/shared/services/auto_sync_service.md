# lib/shared/services/auto_sync_service.dart

Only a bound, unpaused workspace can run automatic sync. Before setup, a saved account permits connection checks and reviewed setup. An unfinished upload or conflict can be recovered manually at its original destination.

**Facade over the shared scheduler.** The lifecycle observer, 30-second save debounce, 15-minute
periodic timer, in-flight guard, and status bookkeeping moved to the `myapps_data` package
(`lib/src/sync/auto_sync_scheduler.dart`). MyDay's differences stay here as hooks.

## Hooks this app supplies

| Hook | Value |
|---|---|
| `storage` | `TodoStorageAdapter` restores dirty generations and pending conflicts before the first attempt. |
| `isAutoSyncActive` | Requires consent, a bound library, enabled `autoSync` and no restore pause. |
| `runSync` | `WebDAVService.sync(config)` — never with `autoResolve`. |
| `consumeLocalDataChanged` | `WebDAVService.consumeLocalDataChanged`. |
| `onPeriodicTick` | **`null` — deliberately.** |
| `onResume` | `ReminderService.instance.refreshMobileSchedules()`. |

**The null periodic hook is load-bearing.** MyDay's daily backup is driven by `ReminderService`'s
30-second loop, not by this scheduler — unlike MyAnime and MyDevice, which run
`BackupService.runAutoBackupIfNeeded` on the periodic tick. Do not "unify" this: wiring the backup in
here would double-drive it.

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| `instance` | static field | A | The singleton. |
| `lastSuccessAt` / `lastFailureAt` / `lastError` / `hasPendingConflicts` | getters | A | In-memory sync status for the settings UI. |
| `status` | getter | A | Return a sync summary without credentials or diagnostic text. |
| `addOnLocalDataChanged` / `removeOnLocalDataChanged` | methods | A | Register and remove UI reload callbacks. |
| `addOnStatusChanged` / `removeOnStatusChanged` | methods | A | Register and remove status-change callbacks. |
| `recordSyncResult(result)` | method | A | Record a manually triggered sync into the same status path. |
| `recordFinalizeResult(ok)` | method | A | Record a conflict finalization. |
| `notifyLocalDataChangedIfNeeded()` | method | A | Fire reload callbacks **if** the engine flag is set. |
| `notifyLocalDataChangedNow()` | method | A | Fire reload callbacks unconditionally (restore, ZIP import). |
| `start()` / `stop()` | methods | A | Begin and end observing lifecycle and running timers. |
| `notifySaved()` | method | A | `localChanges` schedules sync once per committed revision. `notifySaved()` remains an inert compatibility callback. |
| `requestSyncNow()` | method | A | Cancel any pending debounce and sync immediately. |

The 12 grouped rows cover 19 `/// Purpose:` blocks. `status` combines pending edits, uncertain uploads, conflicts, warnings and timestamps in one read-only snapshot.

## Notes

- The scheduler restores pending changes, sync health and retry deadlines from `.sync_base/sync_state.json` and reads unresolved conflicts. The WebDAV status panel omits raw errors and credentials.
- Auto-sync leaves `autoResolve` disabled: true two-sided conflicts are recorded as visible pending
  status rather than silently applying last-writer-wins.
- Overlapping triggers are silently skipped by the in-flight guard.
- `localChanges` schedules sync once per committed revision. `notifySaved()` remains an inert compatibility callback.
- On resume, mobile reminder schedules are refreshed so per-day notification bodies are recomputed
  from current data after suspension.

## Where the scheduler documentation lives

`packages/myapps_data/doc/en-us/functions/src/sync/auto_sync_scheduler.md`.


Current integration uses MyApps-AI v0.6.2, explicit platform injection, the shared source router and the unified settings skeleton. WebDAV entry points require device-local notice acknowledgement before any network request; see [sync.md](../../../sync.md).
