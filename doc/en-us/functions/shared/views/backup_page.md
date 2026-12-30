# lib/shared/views/backup_page.dart

`MyAppsBackupTimeline` groups all available backups by date. `_createBackup` reports a saved, unchanged or failed capture. `MyAppsBackupSettings` offers daily scheduling and retention. Deleting a point or expiring it merges its required data into the next retained point. Replacements are verified before the original files are retired.

## Declarations

| Declaration | Kind | Tier | Purpose |
|---|---|---|---|
| `BackupPage({super.key})` | constructor (`BackupPage`) | B | Create a backup page instance. |
| `createState` | method (`BackupPage`) | B | Create the mutable state object for this widget. |
| `initState` | method (`_BackupPageState`) | B | Kick off the initial settings/backup-list load. |
| `_load` | method (`_BackupPageState`) | B | Load auto-backup settings and the backup list into state. |
| `_createBackup` | method (`_BackupPageState`) | B | Create a manual backup and reload the list. |
| `_toggleAutoBackup` | method (`_BackupPageState`) | B | Toggle and persist the auto-backup setting. |
| `_setRetention` | method (`_BackupPageState`) | B | Set and persist the retention window in days. |
| `_deleteBackup` | method (`_BackupPageState`) | B | Confirm and delete one backup. |
| [`_restoreBackup`](#restorebackup) | method (`_BackupPageState`) | A | Confirm, disable auto-sync, and restore a backup's selected modules/images. |
| `build` | method (`_BackupPageState`) | B | Build the Backup page's widget subtree for the current state. |
| `_RestoreModuleDialog({required this.availableModules})` | constructor (`_RestoreModuleDialog`) | B | Create a restore-module-selection dialog instance. |
| `createState` | method (`_RestoreModuleDialog`) | B | Create the mutable state object for this dialog. |
| `initState` | method (`_RestoreModuleDialogState`) | B | Pre-select every available module. |
| `build` | method (`_RestoreModuleDialogState`) | B | Build the module-selection checkbox list. |
| `_localizedModuleName` | method (`_RestoreModuleDialogState`) | B | Map a module id to its localized display name. Includes `profile` (1.6.0). |

The declaration table covers 16 entries. The module list scrolls and requires a selection. The second dialog shows the selected time and explains that automatic sync pauses.

## Documentation

### `Future<void> _restoreBackup(BackupInfo info)` <a id="restorebackup"></a>

Select modules and confirm the time. Disable automatic sync before the first write. Re-enable it only after a failure with no writes. On success reload the views, warn about missing images and refresh the history. Approval on the WebDAV page is required to publish a restored library.

## Related pages

[Backup and restore](../../../backup-restore.md) and [WebDAV sync](../../../sync.md).
