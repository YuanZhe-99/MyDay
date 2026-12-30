# Backup, Restore, and Import/Export

P3 shared profile ownership and adapters: [shared-ui.md](shared-ui.md). Existing formats and module order are retained.

Primary source: the "Backup, Import, Export, and Images" section of `AGENTS.md`, cross-checked
against `lib/shared/services/backup_service.dart` (skimmed for the blob GC mechanism).

## Backup history

Use **Create backup** to save a recovery point. Daily backups follow the same rules. The first point includes all registered records and their referenced images. Later points store changes and reuse identical images. Unchanged data reuses the last point. Backups work before WebDAV setup and stay on this device. Keep the entire `backups/` directory together when moving history.

The history groups points by date. Use the menu beside a time to restore or delete it. Deleting A from A → B → C merges the data B still needs into B. Deleting B instead keeps A and stores the changes from A to C. The remaining times, records and images are preserved. Automatic expiration follows the same rules. If validation fails, check available space, the records and their images before retrying.

The file store compares registered modules. After [WebDAV setup](sync.md), backups read committed SQLite revisions. Restore checks dependencies and protects current data before replacement. Review the result in WebDAV settings before allowing synchronization. Automatic sync stays off until you enable it.

The reminder service schedules daily backups. Timer entries with matching start times keep their original order and individual durations.

## Restoring existing bundles

Existing JSON bundles and their images remain available in the same list. Only the timeline receives new points.

`BackupService` manages manual backups, a daily auto-backup, retention, and module-selective
restore. Each `backups/backup_*.json` bundle stores data-module JSON strings plus an `_imageRefs`
map pointing at content-addressed image blobs under `backups/blobs/<sha256><ext>`
(`lib/shared/services/backup_service.dart`, `_blobSubDir = 'blobs'`). Identical images across
backups are stored once and shared: when a backup is created, referenced image files are hashed and
deduplicated into the shared blob store, and the bundle records only `refs['images/<name>'] =
'<hash><ext>'` (`bundle['_imageRefs'] = refs`) rather than embedding the image bytes again.

Legacy v1 bundles that instead embed inline base64 `_images` remain restorable — restore checks
`_imageRefs` (v2 blob references) first, then falls back to the legacy inline base64 path.

**Not in a bundle or a ZIP export:** `storage_config.json`, `webdav_config.json`, `.sync_base/`,
and `ai_insights.json` (the on-device AI insight cache, v1.5.0). Bundles and exports iterate the
module registry only, and none of these is registered. A restore therefore never brings back
generated insights; the cards regenerate from the restored data. See
[on-device-ai.md](on-device-ai.md).

Since 1.6.0 bundles and ZIP exports also contain `profile.json` (display name and avatar), and the
avatar file travels in `images/` with the other images. The per-module restore dialog labels it
*Profile*; restoring an older bundle that lacks it leaves the current profile untouched. See
[features/profile.md](features/profile.md).

## Blob garbage collection

- A blob is physically deleted only when **no remaining backup** references it.
- GC runs after deleting or expiring bundles.
- GC **aborts entirely** if any remaining bundle is unparseable — the reference set would be
  unknown, so nothing is deleted under uncertainty:

  > Unknown reference set: never delete blobs under uncertainty.

- GC never deletes blobs younger than a **10-minute grace window**
  (`static const _blobGcGrace = Duration(minutes: 10);`), so a blob written by a backup that is
  concurrently being created cannot be raced and deleted before that backup's bundle file finishes
  referencing it.

## Retention and corrupt-bundle handling

- Bundle writes are atomic via `DataFileSafety`.
- Corrupt (unparseable) bundles are flagged in the backup history with restore disabled, and they
  do **not** count as "already backed up today" — so an interrupted auto-backup is retried on the
  next opportunity instead of being silently considered done.
- `runAutoBackupIfNeeded()` is re-entrancy guarded and runs from the 30-second `ReminderService`
  loop on every platform.
- `BackupService` config I/O goes through `TodoStorage.readConfig()`/`writeConfig()`, consistent
  with the rest of the app's config-preservation rule (see [Architecture](architecture.md)).
- Retention includes a 3-day option alongside the longer retention periods.

## Restore validation and the auto-sync-disable-before-restore safety rule

- **Validation before writing anything:** restore validates every selected module payload via
  `DataFileSafety.validateDataJson` (the same typed-exception validation path used for normal
  loads — see [Architecture](architecture.md)) before writing any file, then writes atomically.
- **Image name sanitization:** restored image names are sanitized to flat `images/<name>` only;
  path-traversal or absolute paths are rejected.
- **Auto-sync disabled before the first write:** when WebDAV auto-sync is enabled, restoring a
  backup disables auto-sync in `webdav_config.json` *before* the first data file is written — with
  no `mounted` gate — so a crash or page disposal mid-restore can never leave restored-old data with
  auto-sync still switched on (which would otherwise let the next background sync propagate
  restored-old data, including deletions, to the remote and to other devices).
- **`RestoreResult`:** `BackupService.restoreBackup` returns a `RestoreResult` with `ok`,
  `wroteAnything`, and `missingImages`. Auto-sync is re-enabled only when the restore failed **and**
  `wroteAnything == false` (i.e. local data is guaranteed untouched) — any restore that wrote at
  least one file keeps auto-sync off until the user explicitly deals with it.
- **After a successful restore**, the backup page:
  1. reloads open pages (`AutoSyncService.notifyLocalDataChangedNow()`),
  2. refreshes mobile reminder schedules,
  3. warns when v2 image blobs were missing from the blob store
     (`backupRestoreMissingImages`), and
  4. keeps synchronization paused for review in WebDAV settings.

## Import/Export — ZIP-only, no more CSV/JSON

`ImportExportService` handles Settings import/export, and it is **ZIP-only** for all six data JSON
files plus images (the older CSV/JSON-file import flows were removed in v1.1.1).

- ZIP import extracts **only allowlisted entries**: the six data JSON files (including `profile.json`, 1.6.0), plus flat files under
  `images/`.
- The resolved output path is confined to the app directory, so a crafted ZIP cannot escape it to
  overwrite configuration files such as `webdav_config.json` or `storage_config.json` — this is the
  same **path-traversal protection** principle used for restored image names above.
- Imported data JSON files are strictly UTF-8 decoded (so Chinese and other non-ASCII text survives
  import correctly), validated before anything is replaced (again via `DataFileSafety`), and written
  through tmp-then-rename.

`ImageService` picks local images, downloads logos/photos, copies bundled bank logos (Full builds),
stores them under `images/` with UUID filenames, resolves relative paths, and rejects tiny
placeholder downloads (a defense against broken/blank image URLs being saved as real images). A
copied bundled logo is an ordinary `images/` file and may be an `.svg`; backup blobs keep each
image's extension (`<sha256><ext>`) and ZIP export/import copy `images/` files by name, so SVGs
back up and restore with no format change.

## Related pages

- [Architecture](architecture.md) — `DataFileSafety` validation and atomic-write mechanics reused
  here.
- [WebDAV Sync](sync.md) — why disabling auto-sync before restore matters, and review after restore.
- [Data Formats](data-formats.md) — the six data JSON files these backup/import flows cover.
