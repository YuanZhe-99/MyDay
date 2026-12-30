# WebDAV Sync

## Enable WebDAV v2

1. Back up the device with the most complete data. Pause edits and auto-sync on older clients. Choose a local filesystem and set any custom desktop storage folder before switching.
2. In **Settings → WebDAV Sync**, save the server, account and original folder. Choose **Set up v2 → Check server** and accept the privacy notice. The app uses temporary files in `/MyDay/v2/` to check competing writes. A custom path gains `v2/` automatically. Do not append it yourself.
3. If no library is registered, choose **Use this device and skip the old cloud data** or **Preview data from the old cloud folder**. The first option never reads old modules, images or locks. The second imports read-only and stops if an old client is syncing or the source changes during reading. Check the modules and differences, then **Confirm and switch to v2**.
4. On other devices, check the same account and folder. An existing library can only be joined. Cloud values are selected by default. Select local changes to carry over individually. The original local files remain available. Repeat the check if another device registers first or the server changes during review.
5. Check the cloud revision and pending count. Use **Sync now** or enable **Auto-sync**. Auto-sync starts off after the switch. Older clients cannot see v2 edits. Finish switching all devices before resuming edits.

After a preview error, retry on the source page or choose this device. If local data changes, refresh the preview and confirm again. Wait on the review page if another operation is running. For unresolved file sync conflicts or unconfirmed uploads, use **Sync now** on the original account and folder. If publication or the local switch is interrupted, keep the folder intact and check for an existing library before continuing.

For Nextcloud, copy the WebDAV address from Files settings and keep the same account and folder. The check handles temporary file locks and creates missing parents in the configured path. Before replacing a file, the app allows a second for Nextcloud to change its ETag. Idle checks still use one request. If HTTP 423 persists, let other uploads finish and retry **Check server**. For HTTP 401 or 403 check the app password and folder permissions. Keep `v2/` intact. Share only the failed step, method and status when reporting errors.

## Synchronization and recovery

`todoWorkspace` stores registered modules in `.replica-v2/active/replica.sqlite`. Each commit updates records, history and pending state together. Scheduled and manual sync check `CURRENT.json` and transfer missing packs and images. After a lost response the next session checks the publication receipt. **Review differences** lets you choose each conflicting value. Unresolved conflicts block publication. Packs are limited to 64 MiB both compressed and expanded. Budget space for local history and remote objects.

Keep the same account and folder. Password rotation is supported. Disconnect leaves the local database in place and reconnecting requires the same destination. The file mover cannot relocate a live database. After restoring a backup, verify the records, choose **Allow sync after restore** on the WebDAV page, then sync when ready. Legacy force upload and download are disabled on v2. If verification fails, retain the current data and `ROOT.json`. Keep the active database off network shares and cloud-synced folders.

## Legacy file protocol

P3 shared profile ownership and adapters: [shared-ui.md](shared-ui.md). Existing formats and module order are retained.

WebDAV sync is per-record three-way merge, not whole-file replacement. The engine behind the merge
step is documented separately in [Three-Way Merge](algorithms/three-way-merge.md); this page covers
the end-to-end flow, retry/heartbeat/wake-lock behavior, per-file error handling, and auto-sync
triggers. Primary source: the "WebDAV Sync" section of `AGENTS.md`, cross-checked against
`lib/shared/services/webdav_service.dart` and `lib/shared/services/sync_merge.dart`.

## The 10-step sync flow

1. **Acquire the remote `.lock`** before any data download, using the stable local client id, one
   upload token, a UTC timestamp, and a 60-second TTL. Active locks from another client block
   uploads; expired locks are treated as failed uploads and may be replaced. A local
   `.sync_base/upload_lock.json` file lets the next launch detect an interrupted upload and
   re-download/re-merge before uploading again.
2. **Download remote JSON** with a discriminated result: only HTTP 404 counts as "missing on
   remote"; any other failure (auth/server/network) records a per-file error and skips that file,
   so local data is never uploaded over an unreadable remote file. (This is the "per-file errors,
   not whole-sync abort" behavior — the same rule MyDevice uses; MyAnime differs slightly here.)
3. **Load local JSON** and the `.sync_base/` base snapshots (the last-synced versions used for
   three-way diffing).
4. **Merge per record** using `modifiedAt` where available. Records whose serialized content is
   identical on both sides merge without raising a conflict, even if both sides bumped
   `modifiedAt` (e.g. after a stale base caused by an earlier failed upload).
5. **Auto-resolve when only one side changed** — no conflict is raised in that case.
6. **Detect conflicts** when the same record changed on both sides since the last sync.
7. **Preserve unknown JSON fields** from base/local/remote so a newer app version's fields survive
   a round-trip through an older version or an unattended merge.
8. **If there are no record conflicts:** save merged local data, force-upload the complete merged
   JSON while `.lock` is still valid, and update the base snapshots. Data JSON PUTs do not use
   data-file `If-Match`/`If-None-Match` — `.lock` is the sole concurrency guard for data writes.
9. **If there are record conflicts:** return them to the user. After the user resolves them,
   `finalizePendingSync` reacquires `.lock` and force-uploads each complete resolved JSON.
10. **Clear the matching remote/local upload lock** after upload completion.

Manual sync uses `autoResolve: false` and shows `SyncConflictDialog`. Auto-sync also leaves
`autoResolve` disabled: it records failures and true two-sided conflicts as visible status in
Settings/WebDAV instead of silently applying last-writer-wins. The user must open the WebDAV page
and resolve conflicts manually — sync never quietly picks a winner for a genuine conflict.

## Per-file error handling (not whole-sync abort)

A single malformed or unreachable remote data file does not block sync of the other files:
per-file errors are accumulated across the run, and only that one file's sync is skipped for the
cycle. This matches MyDevice's behavior (MyAnime aborts differently) — see the sourcing note in
`AGENTS.md`'s WebDAV section.

## The cross-module mixed-resolutions-map safety rule

`finalizePendingSync` takes the mixed cross-module resolutions map **as-is** — it never bulk-casts
it to a single record type. Each merge result (`TodoMergeResult`, `FinanceMergeResult`,
`IntimacyMergeResult`, `WeightMergeResult` in `lib/shared/services/sync_merge.dart`) implements its
own `buildResolved(Map<String, dynamic> resolutions)`, which in turn calls a private
`_resolveList<T>` per record type. That helper looks up each conflict's resolution by id and
type-checks it individually, e.g. in `WeightMergeResult.buildResolved`:

```dart
for (final c in recordConflicts) {
  final resolved = resolutions[c.id];
  // Default to the local record when unresolved or mistyped so
  // conflicting records are never silently dropped.
  result.add(resolved is WeightRecord ? resolved : c.localRecord);
}
```

Because every module does its own `is T` check against the *same* shared `resolutions` map rather
than casting the whole map to `Map<String, T>`, a conflict resolution UI that resolves, say, a
Finance conflict and an Intimacy conflict in the same pass can populate one map and hand it to both
modules' `buildResolved` — each module only touches the entries whose values match its own type.
Before this rule existed, bulk-casting the mixed map crashed on cross-module conflicts. Unresolved
or mistyped entries default to the local record, so a conflicting record is never dropped. See
[Sync Walkthrough](examples/sync-walkthrough.md) for a worked example spanning Finance and
Intimacy conflicts in the same sync.

## Sync Data Reference

Reproduced from `AGENTS.md`:

| File | Merge function | Merge strategy |
| --- | --- | --- |
| `todo_data.json` | `mergeTodoData()` | Daily/one-time records by id + `modifiedAt`; daily log union; daily score LWW per date; settings LWW |
| `finance_data.json` | `mergeFinanceData()` | Accounts/categories/transactions/subscriptions by id + `modifiedAt`; settings LWW |
| `exchange_rates.json` | `mergeExchangeRateJson()` | Snapshot union; newer valid current snapshot wins (a current id that does not resolve to a snapshot is ignored); newer `lastFetchedAt` wins |
| `intimacy_data.json` | `mergeIntimacyData()` | Partners/toys/positions/records/cycleRecords by id + `modifiedAt` (partner `body` rides its partner record); timer history union by start; timer session LWW by `timerSessionModifiedAt`; `userBody` LWW by `userBodyModifiedAt`; settings LWW (sort settings and `chartSettings`) |
| `weight_data.json` | `mergeWeightData()` | Records by id + `modifiedAt`; height follows settings LWW (saving weight data bumps `settingsModifiedAt`, so clearing height syncs); reminder/settings LWW |
| `images/*` | `_syncImages()` | Additive bidirectional, but only for referenced images; extension-agnostic, so `.svg` logos sync like any other image |

`TodoStorage.setStoragePath()` moves everything in the old data folder, including
`webdav_config.json`, `.sync_base/`, `images/` and `backups/`; only `storage_config.json` stays in
the default app directory. See [data-formats.md](data-formats.md#persisted-data-inventory).

`ai_insights.json` (on-device AI insight cache, v1.5.0) is deliberately not a registered module, so
it is never uploaded, downloaded or merged. See [on-device-ai.md](on-device-ai.md).

Full field-level merge semantics (including the generic `mergeRecords` three-way engine and the
`CycleRecord`/`DailyCompletionLog` deletion-vs-union rules) are in
[Three-Way Merge](algorithms/three-way-merge.md).

## Retry, heartbeat, and wake lock

- **`_syncing`** is a static guard that prevents concurrent sync runs.
- **Local files are re-read before write** to detect saves that happened during network I/O.
- **Per-file errors are accumulated** so one malformed data file does not block all files.
- **Data JSON uploads are complete-file force PUTs under `.lock`**; only `.lock` writes/deletes use
  ETag preconditions, and weak ETags are never used for those lock preconditions.
- **`WebDAVService.consumeLocalDataChanged()`** tells `AutoSyncService` to notify UI pages to
  reload after sync writes local files.
- **Image sync is reference-gated**: only images referenced in `finance_data.json` or
  `intimacy_data.json` are synced; orphan images are ignored. Individual image transfer failures
  are non-fatal warnings surfaced through `SyncResult.warnings`.
- Remote image directory listings return `null` on any failure; `_syncImages` then skips the image
  phase with a visible warning instead of treating the unknown remote state as empty (this
  previously caused every referenced image to be re-uploaded after a transient PROPFIND failure).
  Downloaded images set the local-data-changed flag so UI pages reload even when the data JSON
  itself did not change.
- **Retries:** transient network failures (socket/timeout/client errors and HTTP 5xx) are retried
  up to 2 extra times with 1s/2s backoff on data GET/PUT, byte GET/PUT, and PROPFIND listings.
  `.lock` writes are never retried, so a retried create-only PUT cannot misreport lock contention;
  4xx responses are never retried.
- **Heartbeat:** while a data or image PUT is in flight, the held `.lock` is heartbeat-refreshed
  every 20 seconds (`_withLockHeartbeat`), so a transfer slower than the 60-second lock TTL cannot
  let another client treat the lock as expired and upload concurrently. Heartbeat failures are
  swallowed and never abort the in-flight transfer.
- **Progress:** `WebDAVService.progress` is a `ValueNotifier<SyncProgress>` (`sync_progress.dart`)
  publishing connecting/downloading/merging/uploading phases with per-file and per-image counts.
  The service emits raw phases and file names only; the WebDAV page maps phases to localized text
  and renders a `LinearProgressIndicator`.
- **Force operations:** `WebDAVService.forceUpload()` overwrites remote data files and uploads
  referenced images without any merge or conflict check, under the remote `.lock`, then saves base
  snapshots. `WebDAVService.forceDownload()` replaces local data files (JSON-validated first, atomic
  writes) and downloads referenced images without merging, saves base snapshots, and sets the
  local-data-changed flag; it is download-only and takes no remote lock. Both share the `_syncing`
  guard and require a destructive-action confirmation dialog in the WebDAV page. After manual sync
  or force operations the WebDAV page calls `AutoSyncService.notifyLocalDataChangedIfNeeded()` so
  open pages reload without waiting for the next background sync.
- **Wake lock:** foreground sync operations on the WebDAV page (manual sync, conflict finalize
  upload, force upload, force download) hold a screen wake lock through
  `shared/services/sync_wake_lock.dart` (`wakelock_plus`). The lock is reference-counted, only
  enabled if no other feature already holds one (so it never turns off the intimacy timer's
  page-held lock), acquired only after force-action confirmation, released in `finally` on
  completion/failure/cancel/exception, and never used by background auto-sync.

## Auto-sync triggers

`AutoSyncService` is a singleton `WidgetsBindingObserver` with triggers aligned with MyAnime and
MyDevice:

- **App start:** immediate sync.
- **App resume:** immediate sync (also refreshes mobile reminder schedules).
- **Data save:** 30-second debounce after `notifySaved()`.
- **Periodic timer:** every 15 minutes while the process is alive.
- **Saving/enabling a fully configured auto-sync WebDAV setup:** immediate sync via
  `requestSyncNow()`.

The scheduler restores pending changes, sync health and retry deadlines from `.sync_base/sync_state.json` and reads unresolved conflicts. The WebDAV status panel omits raw errors and credentials. Overlapping triggers coalesce, and edits saved during a transfer schedule a follow-up. Conflicts require manual review. Mobile suspension can delay timers until the app resumes.

## Home-screen widget taps

A checkbox or timer tap on a home-screen widget is queued on the device and applied by
`HomeWidgetService.drainActions()` the next time the app runs. Only then is it written to
`todo_data.json` or `intimacy_data.json`, and from there it syncs like any other local edit. The
queue and the widget snapshots never sync. See
[features/home-screen-widgets.md](features/home-screen-widgets.md#interactive-controls).

## The profile file

Since 1.6.0 the registry holds a sixth module, `profile.json` — the user's display name and avatar
(schema in [`data-formats.md`](data-formats.md#profilejson), feature in
[`features/profile.md`](features/profile.md)). It goes through the same engine steps, after the other
five, under the same `.lock`, with its own `.sync_base/profile.json`.

- **The merge never produces a conflict, and needs no base.** Each field merges independently by last
  writer wins on its own timestamp: the name by `displayNameUpdatedAt`, the avatar by
  `avatarUpdatedAt`. A strictly later remote timestamp wins, a tie keeps local, and a side that never
  set the field always loses to one that did. A name changed on one device and an avatar changed on
  another therefore both survive. Unknown keys are unioned with local winning, and the higher
  `version` is kept.
- **Removal is explicit.** Clearing the avatar writes `"avatar": null` with a new timestamp (and
  clearing the name writes `"displayName": null`), so the removal wins the merge like any other edit
  instead of being mistaken for a field that was never set.
- **Avatar names are unique.** The avatar is an ordinary file in `images/` and travels through the
  additive image phase (the module's `referencedImages` returns its basename). Image sync never
  overwrites a file that already exists on the other side and never deletes, so every new avatar gets
  a fresh `images/avatar_<uuid>.jpg` name; re-using one name would leave other devices showing the old
  picture. The replaced avatar is deleted on the device that changed it only: **old avatars remain on
  the WebDAV server and on other devices** (a known limitation).
- **Older builds ignore it.** The engine only requests the file names it has registered and never
  lists the remote root, so a build older than 1.6.0 never fetches `profile.json`; the avatar file
  sits harmlessly in `images/`.
- **Cost.** One extra `GET profile.json` per sync (a 404 for a library that never set a profile); the
  recorded WebDAV transcripts under `test/golden/goldens/myday/` were re-recorded and gained only
  that request (later requests are renumbered).
- Every profile save calls `AutoSyncService.notifySaved`, so the debounced sync runs shortly after an
  edit; after a sync or restore rewrites local data the profile provider reloads.

## Related pages

- [Three-Way Merge](algorithms/three-way-merge.md) — the generic merge engine and per-file
  strategies in full detail.
- [Sync Walkthrough](examples/sync-walkthrough.md) — worked example of the mixed-resolutions-map
  rule across two conflicting modules.
- [Backup & Restore](backup-restore.md) — how restoring a backup interacts with auto-sync
  (disabled before the first file write, force-upload offer afterward).

## AI sources and WebDAV privacy

MyApps-AI v0.6.2 is explicitly split into runtime, platform, models, local UI, sources and llama.cpp packages. Settings uses the unified section skeleton. Global source selection is device-local (`aiSourceSelection`), defaults to system AI, and never chooses online as fallback (MyDay has no online sources). The shared `AiSourceRouter` also keeps the device-local keys `aiComputePreference`, `aiGpuFailures`, `aiCustomModels` and `aiModelAliases`, which are never synced and never in backups. Qwen3.5 0.8B/2B Q4_K_M and Gemma 4 E2B Q4_0 run on the CPU, or on the GPU only where verified and turned on; custom GGUF models can be added from a Hugging Face repository after a warning. Downloads require explicit actions, use pinned URLs and SHA-256, and live under `ai_models/` outside data modules, sync, backup and ZIP. Model leases prevent removal during use. Source switches cancel old work and release model resources. Technical details are a complete, copyable report from the router. System proofreading remains independent in MyNihongo.

WebDAV notice version 1 must be acknowledged on each device before connection testing, manual/force sync or background sync. The record is in device-local storage_config.json. Existing configurations stay intact while sync is paused; the WebDAV page displays a review banner. Declining saves no configuration and makes no request. JSON/images have no application-level encryption; HTTPS protects transit, HTTP does not. Wire format, locks and conflict policy remain unchanged.
