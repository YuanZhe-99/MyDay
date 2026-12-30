# lib/shared/services/backup_service.dart

With WebDAV v2 enabled, the backup engine reads a consistent SQLite snapshot or incremental revision history and protects the current state before restore.

**Facade over the shared engine.** Bundle creation, the content-addressed blob store,
reference-counted GC, retention, and v1/v2 restore moved to the `myapps_data` package
(`lib/src/backup/backup_engine.dart`). This file kept every public name and signature, so the
existing tests run unmodified.

The default v2 bundles retain content-addressed images, and inline v1 images remain readable. With incremental backups enabled, new points use `backups/timeline-v3/`. Unchanged data reuses the last point. See [Backup and restore](../../../backup-restore.md).

**MyDay-specific:** the daily auto-backup is driven by `ReminderService`'s 30-second loop, **not** by
the auto-sync scheduler. See [`auto_sync_service.md`](auto_sync_service.md).

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| [`appDirProvider`](#appdirprovider) | static field | A | Test seam redirecting all backup I/O. |
| [`modules`](#modules) | static field | A | File name to backup module key, derived from the registry. |
| [`autoBackupEnabled`](#settings) | static getter/setter | A | Whether the daily auto-backup runs. |
| `incremental` | static getter/setter | A | Select incremental points for new manual and daily backups. |
| [`retentionDays`](#settings) | static getter/setter | A | Days to keep backups; 0 keeps forever. |
| [`loadSettings()`](#settings) | static method | A | Read backup settings from `storage_config.json`. |
| [`saveSettings()`](#settings) | static method | A | Persist backup settings. |
| [`createBackup()`](#createbackup) | static method | A | Create a full backup or an incremental point. |
| [`runAutoBackupIfNeeded()`](#runautobackupifneeded) | static method | A | Take the once-per-day backup when due. |
| [`listBackups()`](#listbackups) | static method | A | List both formats newest first and flag corrupt entries. |
| [`getBackupModules(file)`](#getbackupmodules) | static method | A | Module ids a bundle contains. |
| [`restoreBackup(file, {moduleKeys})`](#restorebackup) | static method | A | Validate-then-restore a bundle. |
| [`deleteBackup(file)`](#deletebackup) | static method | A | Remove the selected backup and preserve shared dependencies. |

Re-exported types include `BackupInfo{file, date, sizeBytes, corrupt, changedRecords, beforeRestore}` and
`RestoreResult{ok, wroteAnything, missingImages}`.

The 13 table rows group property getters and setters by preference.

## Documentation

### `appDirProvider` <a id="appdirprovider"></a>
- **Kind:** static field, `@visibleForTesting`
- **Notes:** Passed to the storage adapter as a tear-off and read on **every** call, so a test that
  swaps the provider between cases still takes effect on the already-built engine.

### `modules` <a id="modules"></a>
- **Purpose:** Maps data-file name to backup module key for all registered modules.
- **Notes:** Derived from the module registry — one of the five hardcoded copies of the file list
  that the extraction removed.

### Settings: `autoBackupEnabled`, `retentionDays`, `loadSettings()`, `saveSettings()` <a id="settings"></a>
`storage_config.json` stores `autoBackupEnabled`, `backupRetentionDays` and the optional `incrementalBackupEnabled`. Other keys are preserved.

### `createBackup()` <a id="createbackup"></a>
Returns a `Future<File?>` containing a bundle or a point manifest. Failure returns `null`. Image content is deduplicated.

### `runAutoBackupIfNeeded()` <a id="runautobackupifneeded"></a>
`ReminderService` checks both formats for a usable backup today when enabled. Overlapping calls are skipped. A failed attempt can retry on the next trigger.

### `listBackups()` <a id="listbackups"></a>
- **Notes:** Bundles at or below 4 MiB are parsed to compute validity and referenced-blob sizes;
  larger ones are listed by file size alone. Unparseable bundles are flagged `corrupt`, never hidden.

### `getBackupModules(file)` <a id="getbackupmodules"></a>
- **Returns:** Module ids in registry order; empty for an unparseable bundle.

### `restoreBackup(file, {moduleKeys})` <a id="restorebackup"></a>
- **Notes:** Every selected payload is validated through the registry's parser before the first
  write. WebDAV auto-sync is disabled before the first write and re-enabled only when the restore
  failed without writing anything, so restored-old data cannot propagate deletions to other devices.

### `deleteBackup(file)` <a id="deletebackup"></a>
- **Notes:** Blobs younger than a 10-minute grace window are never collected. An unparseable bundle
  aborts the whole GC pass rather than risking deletion of blobs it might reference.

## Where the engine documentation lives

`packages/myapps_data/doc/en-us/functions/src/backup/backup_engine.md`.
