import 'package:material_ui/material_ui.dart';
import '../../app/data_modules.dart';
import 'package:myapps_data/myapps_data.dart'
    show
        MyAppsReplicaPanel,
        MyAppsWebDavSettings,
        MyAppsWebDavStatus,
        MyAppsWebDavAutoSync,
        MyAppsWebDavConnectionActions,
        MyAppsWebDavSyncActions,
        MyAppsWebDavDisconnect,
        MyAppsWebDavSyncPausedBanner,
        WebDavPrivacyStatus;

import '../../l10n/app_localizations.dart';
import '../services/auto_sync_service.dart';
import '../services/sync_progress.dart';
import '../services/sync_wake_lock.dart';
import '../services/webdav_service.dart';
import '../services/webdav_privacy.dart';
import '../utils/adaptive_layout.dart';
import '../widgets/adaptive_tile_grid.dart';
import '../widgets/sync_conflict_dialog.dart';

class WebDAVConfigPage extends StatefulWidget {
  /// Purpose: Create a webdav config page instance.
  /// Inputs: None.
  /// Returns: A new `WebDAVConfigPage` instance.
  /// Side effects: None.
  /// Notes: None.
  const WebDAVConfigPage({super.key});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<WebDAVConfigPage> createState() => _WebDAVConfigPageState();
}

class _WebDAVConfigPageState extends State<WebDAVConfigPage> {
  final _urlController = TextEditingController();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  final _pathController = TextEditingController(text: '/MyDay');
  bool _loading = true;
  bool _testing = false;
  bool _syncing = false;
  bool _isConfigured = false;
  bool _autoSync = false;
  WebDavPrivacyStatus _privacyStatus = WebDavPrivacyStatus.firstEnable;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    AutoSyncService.instance.addOnStatusChanged(_refreshSyncStatus);
    todoWorkspace.state.addListener(_refreshSyncStatus);
    _loadConfig();
  }

  /// Purpose: Refresh this page when background sync status changes.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Triggers a rebuild.
  /// Notes: Internal helper used within this file only.
  void _refreshSyncStatus() {
    if (mounted) setState(() {});
  }

  /// Purpose: Provide the internal load config helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _loadConfig() async {
    final config = await WebDAVService.loadConfig();
    _privacyStatus = await WebDavPrivacy.status(config?.isConfigured ?? false);
    if (!mounted) return;
    if (config != null) {
      _urlController.text = config.serverUrl;
      _userController.text = config.username;
      _passController.text = config.password;
      _pathController.text = config.remotePath;
      _isConfigured = config.isConfigured;
      _autoSync = config.autoSync;
    }
    if (mounted) setState(() => _loading = false);
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    todoWorkspace.state.removeListener(_refreshSyncStatus);
    AutoSyncService.instance.removeOnStatusChanged(_refreshSyncStatus);
    _urlController.dispose();
    _userController.dispose();
    _passController.dispose();
    _pathController.dispose();
    super.dispose();
  }

  /// Purpose: Return current config.
  /// Inputs: None.
  /// Returns: `WebDAVConfig`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  WebDAVConfig get _currentConfig => WebDAVConfig(
    serverUrl: _urlController.text.trim(),
    username: _userController.text.trim(),
    password: _passController.text.trim(),
    remotePath: _pathController.text.trim(),
    autoSync: _autoSync,
  );

  /// Purpose: Provide the internal save config helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. Saving a fully
  /// configured auto-sync setup triggers an immediate background sync
  /// (aligned with MyAnime) so the first sync does not wait for a trigger.
  Future<void> _saveConfig() async {
    final config = _currentConfig;
    if (!await WebDavPrivacy.ensure(context, config)) return;
    if (!await todoWorkspace.accepts(config)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.replicaReconnect)),
      );
      await _loadConfig();
      return;
    }
    await WebDAVService.saveConfig(config);
    _privacyStatus = await WebDavPrivacy.status(config.isConfigured);
    if (mounted) setState(() => _isConfigured = config.isConfigured);
    if (config.isConfigured && config.autoSync) {
      AutoSyncService.instance.requestSyncNow();
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.settingsWebDAVConfigSaved,
          ),
        ),
      );
    }
  }

  /// Purpose: Provide the internal test connection helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _testConnection() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    setState(() => _testing = true);
    final ok = await WebDAVService.testConnection(_currentConfig);
    if (mounted) {
      setState(() => _testing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? AppLocalizations.of(context)!.settingsWebDAVConnectionSuccess
                : AppLocalizations.of(context)!.settingsWebDAVConnectionFailed,
          ),
        ),
      );
    }
  }

  /// Purpose: Provide the internal sync now helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows. Holds
  /// the sync wake lock while the sync request and any conflict finalize
  /// upload run.
  /// Notes: Internal helper used within this file only. The wake lock and
  /// the `_syncing` busy flag are both reset in `finally` around each network
  /// operation, and the lock is never held across the conflict dialog.
  Future<void> _syncNow() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.sync(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();

    // Record conflicts are reviewed in the persistent v2 panel, including after restart.
    if (result.hasConflicts && result.pending == null) return;
    if (result.hasConflicts) {
      final resolutions = await showDialog<Map<String, dynamic>>(
        context: context,
        barrierDismissible: false,
        builder: (_) =>
            SyncConflictDialog(conflicts: result.pending!.allConflicts),
      );
      if (resolutions != null && mounted) {
        setState(() => _syncing = true);
        await SyncWakeLock.acquire();
        bool ok;
        try {
          ok = await WebDAVService.finalizePendingSync(
            _currentConfig,
            result.pending!,
            resolutions,
          );
        } finally {
          await SyncWakeLock.release();
          if (mounted) setState(() => _syncing = false);
        }
        AutoSyncService.instance.recordFinalizeResult(ok);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ok
                    ? AppLocalizations.of(context)!.settingsWebDAVSyncSuccess
                    : AppLocalizations.of(context)!.settingsWebDAVSyncFailed,
              ),
            ),
          );
        }
      } else {
        AutoSyncService.instance.recordSyncResult(result);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context)!.settingsWebDAVSyncFailed,
              ),
            ),
          );
        }
      }
    } else {
      await _showSyncResult(result);
    }
  }

  /// Purpose: Present a non-conflict sync/force result to the user.
  /// Inputs: `result`.
  /// Returns: `Future<void>`.
  /// Side effects: Shows a dialog for failures/warnings or a snackbar on success.
  /// Notes: Internal helper used within this file only.
  Future<void> _showSyncResult(SyncResult result) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    if (!result.success) {
      await _showSyncDialog(l10n.settingsWebDAVSyncFailed, result.error ?? '-');
      return;
    }
    if (result.warnings.isNotEmpty) {
      await _showSyncDialog(
        l10n.settingsWebDAVSyncSuccess,
        '${l10n.settingsWebDAVSyncImageWarnings(result.warnings.length)}\n'
        '${result.warnings.join('\n')}',
      );
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.settingsWebDAVSyncSuccess)));
  }

  /// Purpose: Confirm and run a force upload (local overwrites remote).
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Overwrites remote data after user confirmation. Holds the
  /// sync wake lock while the upload runs.
  /// Notes: Internal helper used within this file only. The wake lock is
  /// acquired only after the user confirms; it and the `_syncing` busy flag
  /// are both reset in `finally`.
  Future<void> _forceUpload() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmForceAction(
      title: l10n.settingsWebDAVForceUploadConfirmTitle,
      body: l10n.settingsWebDAVForceUploadConfirmBody,
      confirmLabel: l10n.settingsWebDAVForceUpload,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.forceUpload(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();
    await _showSyncResult(result);
  }

  /// Purpose: Confirm and run a force download (remote overwrites local).
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Overwrites local data after user confirmation. Holds the
  /// sync wake lock while the download runs.
  /// Notes: Internal helper used within this file only. The wake lock is
  /// acquired only after the user confirms; it and the `_syncing` busy flag
  /// are both reset in `finally`.
  Future<void> _forceDownload() async {
    if (!await WebDavPrivacy.ensure(context, _currentConfig)) return;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await _confirmForceAction(
      title: l10n.settingsWebDAVForceDownloadConfirmTitle,
      body: l10n.settingsWebDAVForceDownloadConfirmBody,
      confirmLabel: l10n.settingsWebDAVForceDownload,
    );
    if (confirmed != true || !mounted) return;
    setState(() => _syncing = true);
    await SyncWakeLock.acquire();
    SyncResult result;
    try {
      result = await WebDAVService.forceDownload(_currentConfig);
    } finally {
      await SyncWakeLock.release();
      if (mounted) setState(() => _syncing = false);
    }
    if (!mounted) return;
    AutoSyncService.instance.recordSyncResult(result);
    AutoSyncService.instance.notifyLocalDataChangedIfNeeded();
    await _showSyncResult(result);
  }

  /// Purpose: Ask the user to confirm a destructive force upload/download.
  /// Inputs: `title`, `body`, `confirmLabel`.
  /// Returns: `Future<bool?>` — true when confirmed.
  /// Side effects: Opens a modal dialog.
  /// Notes: Internal helper used within this file only.
  Future<bool?> _confirmForceAction({
    required String title,
    required String body,
    required String confirmLabel,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx)!.commonCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }

  /// Purpose: Map a sync progress snapshot to a localized status line.
  /// Inputs: `l10n`, `progress`.
  /// Returns: `String`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  String _progressText(AppLocalizations l10n, SyncProgress progress) {
    switch (progress.phase) {
      case SyncPhase.connecting:
        return l10n.syncPhaseConnecting;
      case SyncPhase.downloadingData:
        return l10n.syncPhaseDownloadingData(
          progress.detail ?? '',
          progress.current,
          progress.total,
        );
      case SyncPhase.merging:
        return l10n.syncPhaseMerging(progress.detail ?? '');
      case SyncPhase.uploadingData:
        return l10n.syncPhaseUploadingData(progress.detail ?? '');
      case SyncPhase.uploadingImages:
        return l10n.syncPhaseUploadingImages(progress.current, progress.total);
      case SyncPhase.downloadingImages:
        return l10n.syncPhaseDownloadingImages(
          progress.current,
          progress.total,
        );
      case SyncPhase.idle:
      case SyncPhase.done:
      case SyncPhase.error:
        return '';
    }
  }

  /// Purpose: Show a detailed sync result dialog.
  /// Inputs: `title`, `message`.
  /// Returns: `Future<void>`.
  /// Side effects: Opens a modal dialog.
  /// Notes: Used for long sync errors that do not fit in snackbars.
  Future<void> _showSyncDialog(String title, String message) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: SelectableText(message)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(AppLocalizations.of(context)!.commonOk),
          ),
        ],
      ),
    );
  }

  /// Purpose: Provide the internal disconnect helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _disconnect() async {
    await WebDAVService.deleteConfig();
    _urlController.clear();
    _userController.clear();
    _passController.clear();
    _pathController.text = '/MyDay';
    setState(() {
      _isConfigured = false;
      _autoSync = false;
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.settingsWebDAVConfigRemoved,
          ),
        ),
      );
    }
  }

  /// Purpose: Provide the internal fill nextcloud helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _fillNextcloud() {
    _urlController.text =
        'https://your-nextcloud-host/remote.php/dav/files/USERNAME';
    _pathController.text = '/MyDay';
    setState(() {});
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.settingsWebDAVSync),
        centerTitle: true,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : AdaptiveContentWidth(
              maxWidth: formMaxContentWidth,
              child: ListView(
                padding: navBarAwarePadding(context, const EdgeInsets.all(16)),
                children: [
                  // Presets
                  Wrap(
                    children: [
                      OutlinedButton.icon(
                        onPressed: _fillNextcloud,
                        icon: const Icon(Icons.cloud, size: 18),
                        label: Text(
                          AppLocalizations.of(context)!.settingsWebDAVNextcloud,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Server URL
                  if (_privacyStatus == WebDavPrivacyStatus.syncPaused)
                    MyAppsWebDavSyncPausedBanner(
                      message: l10n.webdavPrivacyPaused,
                      reviewLabel: l10n.webdavPrivacyReview,
                      onReview: () async {
                        if (await WebDavPrivacy.ensure(
                          context,
                          _currentConfig,
                        )) {
                          await _loadConfig();
                          AutoSyncService.instance.requestSyncNow();
                        }
                      },
                    ),
                  MyAppsReplicaPanel(
                    workspace: todoWorkspace,
                    configured: _isConfigured,
                    busy: _testing || _syncing,
                    config: () => _currentConfig,
                    ensure: WebDavPrivacy.ensure,
                    authorized: WebDavPrivacy.allowed,
                    onChanged: () async {
                      final service = AutoSyncService.instance;
                      service.notifyLocalDataChangedNow();
                      if (mounted) await _loadConfig();
                    },
                    setupLabels: (
                      verify: l10n.replicaVerify,
                      publish: l10n.replicaPublish,
                      install: l10n.replicaInstall,
                      refresh: l10n.replicaRefresh,
                      recheck: l10n.replicaRecheck,
                      busy: l10n.replicaBusy,
                      legacyConflict: l10n.replicaLegacyConflict,
                      legacyUncertain: l10n.replicaLegacyUncertain,
                      localChanged: l10n.replicaLocalChanged,
                      remoteChanged: l10n.replicaRemoteChanged,
                      legacyBusy: l10n.replicaLegacyBusy,
                      legacyEmpty: l10n.replicaLegacyEmpty,
                      reconcile: l10n.replicaReconcile,
                      localReview: l10n.replicaLocalReview,
                      source: l10n.replicaSource,
                    ),
                    errorLabels: (
                      address: l10n.replicaAddress,
                      locked: l10n.replicaLocked,
                      limited: l10n.replicaLimited,
                      quota: l10n.replicaQuota,
                      server: l10n.replicaServer,
                      network: l10n.replicaNetwork,
                    ),
                    labels: (
                      title: l10n.replicaTitle,
                      intro: l10n.replicaIntro,
                      configure: l10n.replicaConfigure,
                      start: l10n.replicaStart,
                      check: l10n.replicaCheck,
                      disclosure: l10n.replicaDisclosure,
                      localSource: l10n.replicaLocalSource,
                      legacySource: l10n.replicaLegacySource,
                      choose: l10n.replicaChoose,
                      join: l10n.replicaJoin,
                      initialize: l10n.replicaInitialize,
                      review: l10n.replicaReview,
                      reviewHint: l10n.replicaReviewHint,
                      activate: l10n.replicaActivate,
                      ready: l10n.replicaReady,
                      pending: l10n.replicaPending,
                      revision: l10n.replicaRevision,
                      conflicts: l10n.replicaConflicts,
                      local: l10n.replicaLocal,
                      cloud: l10n.replicaCloud,
                      absent: l10n.replicaAbsent,
                      apply: l10n.replicaApply,
                      paused: l10n.replicaPaused,
                      approve: l10n.replicaApprove,
                      failure: l10n.replicaFailure,
                      unsupported: l10n.replicaUnsupported,
                      changed: l10n.replicaChanged,
                      denied: l10n.replicaDenied,
                      invalid: l10n.replicaInvalid,
                      reconnect: l10n.replicaReconnect,
                      working: l10n.replicaWorking,
                      cancel: l10n.commonCancel,
                      module: (name) => switch (name) {
                        'todo' => l10n.backupModuleTodo,
                        'finance' => l10n.backupModuleFinance,
                        'exchangeRates' => l10n.backupModuleRates,
                        'intimacy' => l10n.backupModuleIntimacy,
                        'weight' => l10n.backupModuleWeight,
                        'profile' => l10n.backupModuleProfile,
                        '@images' => l10n.replicaImages,
                        _ => name,
                      },
                    ),
                  ),
                  MyAppsWebDavSettings(
                    urlController: _urlController,
                    usernameController: _userController,
                    passwordController: _passController,
                    pathController: _pathController,
                    urlLabel: AppLocalizations.of(
                      context,
                    )!.settingsWebDAVServerURL,
                    usernameLabel: AppLocalizations.of(
                      context,
                    )!.settingsWebDAVUsername,
                    passwordLabel: AppLocalizations.of(
                      context,
                    )!.settingsWebDAVPassword,
                    pathLabel: AppLocalizations.of(
                      context,
                    )!.settingsWebDAVRemotePath,
                    pathHint: '/MyDay',
                  ),
                  const SizedBox(height: 24),

                  // Actions
                  MyAppsWebDavConnectionActions(
                    saveLabel: AppLocalizations.of(context)!.commonSave,
                    testLabel: AppLocalizations.of(
                      context,
                    )!.settingsWebDAVTestConnection,
                    onSave: _saveConfig,
                    onTest: _testConnection,
                    testing: _testing,
                  ),
                  const SizedBox(height: 12),

                  if (_isConfigured) ...[
                    MyAppsWebDavStatus(
                      status: AutoSyncService.instance.status,
                      automatic:
                          _autoSync &&
                          _privacyStatus != WebDavPrivacyStatus.syncPaused,
                      pending: l10n.syncPending,
                      uncertain: l10n.syncUncertain,
                      retry: l10n.syncRetry,
                      conflict: l10n.settingsWebDAVAutoSyncConflict,
                      failed: l10n.settingsWebDAVSyncFailed,
                      lastSuccess: l10n.settingsWebDAVLastSuccess,
                      warnings: l10n.settingsWebDAVSyncImageWarnings,
                    ),
                    ValueListenableBuilder<SyncProgress>(
                      valueListenable: WebDAVService.progress,
                      builder: (context, progress, _) {
                        if (!progress.isRunning) {
                          return const SizedBox.shrink();
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LinearProgressIndicator(value: progress.fraction),
                            const SizedBox(height: 8),
                            Text(
                              _progressText(
                                AppLocalizations.of(context)!,
                                progress,
                              ),
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: 12),
                          ],
                        );
                      },
                    ),
                    if (todoWorkspace.state.value?.paused != true)
                      MyAppsWebDavSyncActions(
                        allowForce: todoWorkspace.state.value == null,
                        syncing: _syncing,
                        syncLabel: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVSyncNow,
                        syncingLabel: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVSyncing,
                        uploadLabel: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVForceUpload,
                        downloadLabel: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVForceDownload,
                        onSync: _syncNow,
                        onUpload: _forceUpload,
                        onDownload: _forceDownload,
                      ),
                    const SizedBox(height: 12),
                    if (todoWorkspace.state.value?.paused != true)
                      MyAppsWebDavAutoSync(
                        title: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVAutoSync,
                        description: AppLocalizations.of(
                          context,
                        )!.settingsWebDAVAutoSyncDesc,
                        value: _autoSync,
                        onChanged: (v) async {
                          setState(() => _autoSync = v);
                          await _saveConfig();
                          if (mounted) await _loadConfig();
                        },
                      ),
                    const SizedBox(height: 12),
                    MyAppsWebDavDisconnect(
                      onPressed: _disconnect,
                      label: AppLocalizations.of(
                        context,
                      )!.settingsWebDAVDisconnect,
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
