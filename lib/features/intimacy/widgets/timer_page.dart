import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:myapps_widget/myapps_widget.dart' show WidgetAction;
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/services/home_widget_payloads.dart';
import '../../../shared/services/home_widget_service.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../todo/services/todo_storage.dart';
import '../models/intimacy_record.dart';
import '../utils/thrust_timeline.dart';
import 'add_record_dialog.dart';

/// Purpose: Describe how timer state changes are persisted outside this page.
/// Inputs: Timer history/session snapshots plus per-field change flags.
/// Returns: `Future<void>`.
/// Side effects: Implementations usually write updated intimacy data to storage.
/// Notes: Used so accidental app exits still keep the latest stopwatch state.
typedef TimerStateChanged =
    Future<void> Function({
      required List<TimerHistoryEntry> history,
      required IntimacyTimerSession? session,
      required bool historyChanged,
      required bool timerSessionChanged,
      required int? retentionDays,
      required bool retentionChanged,
    });

/// Result returned from TimerPage: either a new record, or updated timer
/// session / history / retention, or both.
class TimerPageResult {
  final IntimacyRecord? record;
  final List<TimerHistoryEntry>? updatedHistory;
  final IntimacyTimerSession? updatedTimerSession;
  final int? updatedRetentionDays;
  final bool historyChanged;
  final bool timerSessionChanged;

  /// true if retention was explicitly set (even if null = permanent)
  final bool retentionChanged;

  /// Purpose: Create a timer page result instance.
  /// Inputs: `historyChanged`, `timerSessionChanged`, and `retentionChanged`.
  /// Returns: A new `TimerPageResult` instance.
  /// Side effects: None.
  /// Notes: None.
  const TimerPageResult({
    this.record,
    this.updatedHistory,
    this.updatedTimerSession,
    this.updatedRetentionDays,
    this.historyChanged = false,
    this.timerSessionChanged = false,
    this.retentionChanged = false,
  });
}

class TimerPage extends StatefulWidget {
  final List<Partner> partners;
  final List<Toy> toys;
  final List<Position> positions;
  final List<TimerHistoryEntry> timerHistory;
  final IntimacyTimerSession? timerSession;
  final int? timerHistoryRetentionDays;
  final TimerStateChanged onStateChanged;

  /// Purpose: Create a timer page instance.
  /// Inputs: `positions`, current timer state, and persistence callback.
  /// Returns: A new `TimerPage` instance.
  /// Side effects: None.
  /// Notes: None.
  const TimerPage({
    super.key,
    required this.partners,
    required this.toys,
    this.positions = const [],
    required this.timerHistory,
    this.timerSession,
    this.timerHistoryRetentionDays,
    required this.onStateChanged,
  });

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> with WidgetsBindingObserver {
  static const int _estimatedThrustUnit = 100;
  static const String _keepScreenAwakeConfigKey =
      'intimacyTimerKeepScreenAwake';

  // Wall-clock based timer: immune to screen-off / app-suspend.
  DateTime? _firstStartedAt; // wall-clock moment the user first pressed Start
  DateTime? _startedAt; // wall-clock moment the timer was (re)started
  Duration _accumulated = Duration.zero; // elapsed before last pause
  Timer? _ticker;
  bool _running = false;
  ThrustTimeline _timeline = ThrustTimeline.empty();
  bool _keepScreenAwake = false;
  bool _wakelockEnabledByPage = false;
  bool _disposed = false;

  late List<TimerHistoryEntry> _history;
  late int? _retentionDays;
  bool _retentionChanged = false;
  bool _historyChanged = false;
  bool _timerSessionChanged = false;

  /// Purpose: Return elapsed.
  /// Inputs: None.
  /// Returns: `Duration`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  Duration get _elapsed =>
      _accumulated +
      (_running && _startedAt != null
          ? DateTime.now().difference(_startedAt!)
          : Duration.zero);

  /// Purpose: Return the live thrust count in actual repetitions.
  /// Inputs: None.
  /// Returns: `int` — the timeline's total.
  /// Side effects: None.
  /// Notes: Derived from `_timeline`, so the count and the curve can never
  /// disagree.
  int get _thrustCount => _timeline.total;

  /// Purpose: Recover a press timeline from a stored session or history entry.
  /// Inputs: `timeline` — the stored timeline, if any; `count`/`unit` — the
  /// stored total; `elapsed` — where to place a seeded event.
  /// Returns: `ThrustTimeline`.
  /// Side effects: None.
  /// Notes: Data saved before v1.5.5 has only a total, which becomes one event
  /// at `elapsed`. A stored timeline whose total disagrees with the stored
  /// count is also replaced by a seed, so the count shown never changes on
  /// restore.
  ThrustTimeline _restoreTimeline(
    ThrustTimeline? timeline,
    int count,
    int unit,
    Duration elapsed,
  ) {
    final actual = _actualThrustCount(count, unit);
    if (timeline != null && timeline.total == actual) return timeline;
    return ThrustTimeline.seed(elapsed.inMilliseconds, actual);
  }

  // ── lifecycle ──────────────────────────────────────────────────────

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _retentionDays = widget.timerHistoryRetentionDays;
    _history = _applyRetention(List.of(widget.timerHistory));
    if (_history.length != widget.timerHistory.length) {
      _historyChanged = true;
    }
    final session = widget.timerSession;
    if (session != null) {
      _firstStartedAt = session.firstStartedAt;
      _startedAt = session.running ? session.startedAt : null;
      _accumulated = session.accumulated;
      _running = session.running;
      _timeline = _restoreTimeline(
        session.thrustTimeline,
        session.thrustCount,
        session.thrustCountUnit,
        session.elapsedAt(DateTime.now()),
      );
      if (_running) _ensureTicker();
    }
    unawaited(_loadKeepScreenAwakeSetting());
    HomeWidgetService.timerActionHandler = _applyWidgetActions;
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners,
  /// including the home-screen widget timer handler.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    _disposed = true;
    if (HomeWidgetService.timerActionHandler == _applyWidgetActions) {
      HomeWidgetService.timerActionHandler = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _ticker?.cancel();
    _releaseWakelock();
    super.dispose();
  }

  /// Purpose: Implement the did change app lifecycle state behavior for this file.
  /// Inputs: `state`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_running) {
        _ensureTicker();
        setState(() {});
      }
      if (_keepScreenAwake) {
        unawaited(_applyWakelock());
      }
    }
  }

  /// Purpose: Load the timer wakelock preference from local-only app config.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Reads storage config, updates UI state, and may enable wakelock.
  /// Notes: This preference is intentionally not part of synced intimacy data.
  Future<void> _loadKeepScreenAwakeSetting() async {
    final config = await TodoStorage.readConfig();
    final enabled = config[_keepScreenAwakeConfigKey] == true;
    if (!mounted) return;
    setState(() => _keepScreenAwake = enabled);
    await _applyWakelock();
  }

  /// Purpose: Persist and apply the timer wakelock preference.
  /// Inputs: `enabled`.
  /// Returns: `Future<void>`.
  /// Side effects: Writes storage config, updates UI state, and toggles wakelock.
  /// Notes: Storage config preserves unrelated keys written by other modules.
  Future<void> _setKeepScreenAwake(bool enabled) async {
    setState(() => _keepScreenAwake = enabled);
    await _applyWakelock();
    await TodoStorage.writeConfig({_keepScreenAwakeConfigKey: enabled});
  }

  /// Purpose: Apply the current wakelock preference while this page is visible.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Enables or disables the platform screen wakelock.
  /// Notes: The page only disables wakelock if it enabled it earlier.
  Future<void> _applyWakelock() async {
    if (_keepScreenAwake && !_disposed) {
      await WakelockPlus.enable();
      if (_disposed || !_keepScreenAwake) {
        await WakelockPlus.disable();
        _wakelockEnabledByPage = false;
      } else {
        _wakelockEnabledByPage = true;
      }
    } else if (_wakelockEnabledByPage) {
      await WakelockPlus.disable();
      _wakelockEnabledByPage = false;
    }
  }

  /// Purpose: Release a wakelock held by this timer page.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May disable the platform screen wakelock.
  /// Notes: Called from `dispose`, so the async platform call is intentionally unawaited.
  void _releaseWakelock() {
    if (!_wakelockEnabledByPage) return;
    _wakelockEnabledByPage = false;
    unawaited(WakelockPlus.disable());
  }

  // ── retention ──────────────────────────────────────────────────────

  /// Purpose: Provide the internal apply retention helper for this file.
  /// Inputs: `entries`.
  /// Returns: `List<TimerHistoryEntry>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<TimerHistoryEntry> _applyRetention(List<TimerHistoryEntry> entries) {
    if (_retentionDays == null) return entries; // permanent
    final cutoff = DateTime.now().subtract(Duration(days: _retentionDays!));
    return entries.where((e) => e.start.isAfter(cutoff)).toList();
  }

  // ── timer controls ─────────────────────────────────────────────────

  /// Purpose: Apply timer taps queued by the home-screen widget while this
  /// page is open.
  /// Inputs: `actions` — `start`, `pause` and `add` actions, oldest first.
  /// Returns: `Future<void>`.
  /// Side effects: Updates the stopwatch state and persists the session.
  /// Notes: Registered as `HomeWidgetService.timerActionHandler`, so the
  /// page's in-memory session is never overwritten by a file write. Each
  /// action takes effect at its tap instant, with the same semantics as
  /// `HomeWidgetActions.applyTimer`.
  Future<void> _applyWidgetActions(List<WidgetAction> actions) async {
    var changed = false;
    for (final action in actions) {
      final at = action.at.toLocal();
      switch (action.action) {
        case 'start':
          if (_running) continue;
          _firstStartedAt ??= at;
          _startedAt = at;
          _running = true;
          changed = true;
        case 'pause':
          final startedAt = _startedAt;
          if (!_running || startedAt == null) continue;
          final segment = at.difference(startedAt);
          _accumulated += segment.isNegative ? Duration.zero : segment;
          _startedAt = null;
          _running = false;
          changed = true;
        case 'add':
          if (_firstStartedAt == null) continue;
          final startedAt = _startedAt;
          final elapsed = _running && startedAt != null
              ? _accumulated + at.difference(startedAt)
              : _accumulated;
          final n = action.args['n'];
          final next = _timeline.add(
            elapsed.inMilliseconds,
            n is num ? n.toInt() : HomeWidgetPayloads.timerStep,
          );
          if (identical(next, _timeline)) continue;
          _timeline = next;
          changed = true;
      }
    }
    if (!changed || _disposed) return;
    if (_running) {
      _ensureTicker();
    } else {
      _ticker?.cancel();
    }
    setState(() {});
    await _persistState(timerSessionChanged: true);
  }

  /// Purpose: Provide the internal start helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _start() async {
    _firstStartedAt ??= DateTime.now();
    _startedAt = DateTime.now();
    _running = true;
    _ensureTicker();
    setState(() {});
    await _persistState(timerSessionChanged: true);
  }

  /// Purpose: Provide the internal pause helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _pause() async {
    if (_running && _startedAt != null) {
      _accumulated += DateTime.now().difference(_startedAt!);
    }
    _startedAt = null;
    _running = false;
    _ticker?.cancel();
    setState(() {});
    await _persistState(timerSessionChanged: true);
  }

  /// Purpose: Adjust the timer's thrust count by actual repetitions.
  /// Inputs: `delta` — positive to record a press, negative to undo.
  /// Returns: `Future<void>`.
  /// Side effects: Updates UI state and persists the timer session snapshot.
  /// Notes: A positive delta is recorded at the current stopwatch time. A
  /// negative delta undoes the latest presses until exactly that many are
  /// removed, trimming the last one it reaches if needed, and never goes
  /// below zero. See `ThrustTimeline.undo`.
  Future<void> _changeThrustCount(int delta) async {
    final next = delta < 0
        ? _timeline.undo(-delta)
        : _timeline.add(_elapsed.inMilliseconds, delta);
    if (identical(next, _timeline)) return;
    setState(() => _timeline = next);
    await _persistState(timerSessionChanged: true);
  }

  /// Purpose: Convert a stored count/unit pair to actual repetitions.
  /// Inputs: Stored `count` and `unit`.
  /// Returns: Actual repetition count.
  /// Side effects: None.
  /// Notes: `x100` stores estimates compactly; `x1` stores exact non-round counts.
  int _actualThrustCount(int count, int unit) {
    if (count <= 0) return 0;
    return unit == 1 ? count : count * unit;
  }

  /// Purpose: Return the unit that should be used when persisting the current count.
  /// Inputs: None.
  /// Returns: `int`.
  /// Side effects: None.
  /// Notes: Non-100-multiple values must be stored as exact `x1` counts.
  int get _storedThrustCountUnit =>
      _thrustCount > 0 && _thrustCount % _estimatedThrustUnit != 0
      ? 1
      : _estimatedThrustUnit;

  /// Purpose: Return the count value to persist with the current unit.
  /// Inputs: None.
  /// Returns: `int`.
  /// Side effects: None.
  /// Notes: `x100` values store hundreds, while `x1` values store actual repetitions.
  int get _storedThrustCount => _storedThrustCountUnit == 1
      ? _thrustCount
      : _thrustCount ~/ _estimatedThrustUnit;

  /// Purpose: Format the current thrust count for display.
  /// Inputs: None.
  /// Returns: `String`.
  /// Side effects: None.
  /// Notes: Mirrors the persisted unit selection so users can see when exact `x1` is used.
  String get _thrustCountLabel =>
      '$_storedThrustCount x$_storedThrustCountUnit';

  /// Purpose: Provide the internal reset helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _reset() async {
    _accumulated = Duration.zero;
    _firstStartedAt = null;
    _startedAt = null;
    _running = false;
    _timeline = ThrustTimeline.empty();
    _ticker?.cancel();
    setState(() {});
    await _persistState(timerSessionChanged: true);
  }

  /// Purpose: Provide the internal ensure ticker helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _ensureTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {});
    });
  }

  /// Purpose: Return session start time.
  /// Inputs: None.
  /// Returns: `DateTime?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  DateTime? get _sessionStartTime => _firstStartedAt;

  /// Purpose: Return a persistable snapshot of the current timer session.
  /// Inputs: None.
  /// Returns: `IntimacyTimerSession?`.
  /// Side effects: None.
  /// Notes: Null means there is no interrupted or active stopwatch to restore.
  IntimacyTimerSession? get _timerSession {
    final firstStartedAt = _firstStartedAt;
    if (firstStartedAt == null) return null;
    return IntimacyTimerSession(
      firstStartedAt: firstStartedAt,
      startedAt: _running ? _startedAt : null,
      accumulated: _accumulated,
      running: _running,
      thrustCount: _storedThrustCount,
      thrustCountUnit: _storedThrustCountUnit,
      thrustTimeline: _timeline,
    );
  }

  /// Purpose: Persist timer state changes while the timer page is still open.
  /// Inputs: Change flags for history, timer session, and retention settings.
  /// Returns: `Future<void>`.
  /// Side effects: Asks the parent page to write updated intimacy data to storage.
  /// Notes: State is written on user actions, not every displayed timer tick.
  Future<void> _persistState({
    bool historyChanged = false,
    bool timerSessionChanged = false,
    bool retentionChanged = false,
  }) async {
    if (historyChanged) _historyChanged = true;
    if (timerSessionChanged) _timerSessionChanged = true;
    if (retentionChanged) _retentionChanged = true;
    if (!historyChanged && !timerSessionChanged && !retentionChanged) return;
    await widget.onStateChanged(
      history: _history,
      session: _timerSession,
      historyChanged: historyChanged,
      timerSessionChanged: timerSessionChanged,
      retentionDays: _retentionDays,
      retentionChanged: retentionChanged,
    );
  }

  // ── pop helpers ─────────────────────────────────────────────────────

  /// Purpose: Provide the internal pop with history if changed helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _popWithHistoryIfChanged() {
    if (_historyChanged || _timerSessionChanged || _retentionChanged) {
      Navigator.pop(
        context,
        TimerPageResult(
          updatedHistory: _history,
          updatedTimerSession: _timerSession,
          updatedRetentionDays: _retentionDays,
          historyChanged: _historyChanged,
          timerSessionChanged: _timerSessionChanged,
          retentionChanged: _retentionChanged,
        ),
      );
    } else {
      Navigator.pop(context);
    }
  }

  // ── save ────────────────────────────────────────────────────────────

  /// Purpose: Provide the internal save record helper for this file.
  /// Inputs: Optional `prefillEntry` from timer history.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _saveRecord({TimerHistoryEntry? prefillEntry}) async {
    final elapsed = prefillEntry?.duration ?? _elapsed;
    final prefillThrustCount = prefillEntry?.thrustCount ?? _storedThrustCount;
    final prefillThrustCountUnit =
        prefillEntry?.thrustCountUnit ?? _storedThrustCountUnit;
    final prefillThrustTimeline = prefillEntry != null
        ? prefillEntry.thrustTimeline
        : _timeline;
    final sessionStart = prefillEntry != null
        ? prefillEntry.start
        : (_sessionStartTime ?? DateTime.now().subtract(elapsed));
    if (prefillEntry == null) await _pause();

    // Add to history
    if (prefillEntry == null) {
      final entry = TimerHistoryEntry(
        start: sessionStart,
        duration: elapsed,
        thrustCount: _storedThrustCount,
        thrustCountUnit: _storedThrustCountUnit,
        thrustTimeline: _timeline,
      );
      setState(() {
        _history.insert(0, entry);
        _history = _applyRetention(_history);
        _historyChanged = true;
      });
      await _persistState(historyChanged: true);
    }
    if (!mounted) return;

    final record = await showDialog<IntimacyRecord>(
      context: context,
      builder: (_) => AddRecordDialog(
        prefillDuration: elapsed,
        initialThrustCount: prefillThrustCount > 0 ? prefillThrustCount : null,
        initialThrustCountUnit: prefillThrustCountUnit,
        prefillThrustTimeline: prefillThrustTimeline,
        partners: widget.partners,
        toys: widget.toys,
        positions: widget.positions,
      ),
    );

    if (record != null && mounted) {
      final clearedTimerSession = prefillEntry == null;
      if (clearedTimerSession) {
        _accumulated = Duration.zero;
        _firstStartedAt = null;
        _startedAt = null;
        _running = false;
        _timeline = ThrustTimeline.empty();
        _ticker?.cancel();
        await _persistState(timerSessionChanged: true);
        if (!mounted) return;
      }
      Navigator.pop(
        context,
        TimerPageResult(
          record: record,
          updatedHistory: _history,
          updatedTimerSession: _timerSession,
          updatedRetentionDays: _retentionDays,
          historyChanged: _historyChanged,
          timerSessionChanged: clearedTimerSession,
          retentionChanged: _retentionChanged,
        ),
      );
    }
  }

  // ── formatting ──────────────────────────────────────────────────────

  /// Purpose: Provide the internal format duration helper for this file.
  /// Inputs: `d`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _formatDuration(Duration d) {
    final hours = d.inHours.toString().padLeft(2, '0');
    final minutes = (d.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }

  /// Purpose: Provide the internal format date time helper for this file.
  /// Inputs: `dt`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _formatDateTime(DateTime dt) =>
      DateFormat('MM/dd HH:mm:ss').format(dt);

  /// Purpose: Confirm and restore a timer history entry as a running stopwatch.
  /// Inputs: `entry`.
  /// Returns: `Future<void>`.
  /// Side effects: Opens a confirmation dialog, removes history, and persists timer state.
  /// Notes: Any current running timer keeps ticking while the confirmation dialog is open.
  Future<void> _confirmRestoreHistory(TimerHistoryEntry entry) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.intimacyTimerRestoreConfirmTitle),
        content: Text(l10n.intimacyTimerRestoreConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    _ticker?.cancel();
    setState(() {
      _history.remove(entry);
      _historyChanged = true;
      _firstStartedAt = entry.start;
      _startedAt = DateTime.now();
      _accumulated = entry.duration;
      _running = true;
      _timeline = _restoreTimeline(
        entry.thrustTimeline,
        entry.thrustCount,
        entry.thrustCountUnit,
        entry.duration,
      );
      _timerSessionChanged = true;
    });
    _ensureTicker();
    await _persistState(historyChanged: true, timerSessionChanged: true);
  }

  // ── build ───────────────────────────────────────────────────────────

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isRunning = _running;
    final hasElapsed = _elapsed > Duration.zero;
    final sessionStart = _sessionStartTime;
    // Pushed on top of the shell, so its own width is the whole width. Gated on
    // the app-wide shape rule for consistency with every other split surface —
    // which costs a phone in landscape the split it would benefit from most.
    // That trade is recorded in doc/en-us/adaptive-layout.md.
    final screen = MediaQuery.sizeOf(context);
    final twoPane = canSplitLayout(screen.width, screen.height);
    final digitStyle = useCompactTimerDisplay(screen.width)
        ? theme.textTheme.displayMedium
        : theme.textTheme.displayLarge;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _popWithHistoryIfChanged();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.intimacyTimer), centerTitle: true),
        body: _TimerBody(
          twoPane: twoPane,
          // ── main timer area ── (_TimerBody adds padding and scrolling)
          timer: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (sessionStart != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    '${l10n.intimacyTimerStartedAt} ${_formatDateTime(sessionStart)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ),

              Text(
                _formatDuration(_elapsed),
                style: digitStyle?.copyWith(
                  fontWeight: FontWeight.w300,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              if (sessionStart != null || hasElapsed) ...[
                const SizedBox(height: 16),
                Text(
                  '${l10n.intimacyThrustCountShort}: $_thrustCountLabel',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Tooltip(
                      message: l10n.intimacyThrustUndoHint,
                      child: OutlinedButton.icon(
                        onPressed: _thrustCount > 0
                            ? () => _changeThrustCount(-100)
                            : null,
                        icon: const Icon(Icons.remove),
                        label: const Text('-100'),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () => _changeThrustCount(100),
                      icon: const Icon(Icons.add),
                      label: const Text('+100'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _changeThrustCount(50),
                      icon: const Icon(Icons.add),
                      label: const Text('+50'),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: () => _changeThrustCount(10),
                      icon: const Icon(Icons.add),
                      label: const Text('+10'),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  secondary: const Icon(Icons.lightbulb_outline),
                  title: Text(l10n.intimacyTimerKeepScreenAwake),
                  subtitle: Text(l10n.intimacyTimerKeepScreenAwakeDesc),
                  value: _keepScreenAwake,
                  onChanged: (value) {
                    unawaited(_setKeepScreenAwake(value));
                  },
                ),
              ),
              const SizedBox(height: 32),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  if (!isRunning && !hasElapsed)
                    FilledButton.icon(
                      onPressed: () => _start(),
                      icon: const Icon(Icons.play_arrow),
                      label: Text(l10n.intimacyStart),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                    ),

                  if (isRunning) ...[
                    OutlinedButton.icon(
                      onPressed: () => _pause(),
                      icon: const Icon(Icons.pause),
                      label: Text(l10n.intimacyPause),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () => _saveRecord(),
                      icon: const Icon(Icons.stop),
                      label: Text(l10n.intimacyStopSave),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ],

                  if (!isRunning && hasElapsed) ...[
                    OutlinedButton.icon(
                      onPressed: () => _start(),
                      icon: const Icon(Icons.play_arrow),
                      label: Text(l10n.intimacyResume),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: () => _saveRecord(),
                      icon: const Icon(Icons.save),
                      label: Text(l10n.commonSave),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _reset(),
                      icon: const Icon(Icons.refresh),
                      label: Text(l10n.intimacyReset),
                    ),
                  ],
                ],
              ),
            ],
          ),
          history: [
            // ── history section ──
            if (_history.isNotEmpty) ...[
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.history,
                      size: 18,
                      color: theme.colorScheme.outline,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.intimacyTimerHistory,
                      style: theme.textTheme.titleSmall,
                    ),
                    const Spacer(),
                    // Retention picker
                    _buildRetentionChip(theme, l10n),
                    const SizedBox(width: 4),
                    TextButton.icon(
                      onPressed: () async {
                        setState(() {
                          _history.clear();
                          _historyChanged = true;
                        });
                        await _persistState(historyChanged: true);
                      },
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: Text(l10n.intimacyTimerClearHistory),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                    ),
                  ],
                ),
              ),
              for (final entry in _history)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.timer_outlined, size: 20),
                  title: Text(
                    _formatDuration(entry.duration),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  subtitle: Text(
                    entry.thrustCount > 0
                        ? '${_formatDateTime(entry.start)} - ${l10n.intimacyThrustCountShort}: ${entry.thrustCount} x${entry.thrustCountUnit}'
                        : _formatDateTime(entry.start),
                    style: theme.textTheme.bodySmall,
                  ),
                  onTap: () => _saveRecord(prefillEntry: entry),
                  trailing: IconButton(
                    tooltip: l10n.intimacyTimerRestore,
                    icon: const Icon(Icons.restore, size: 20),
                    onPressed: () => _confirmRestoreHistory(entry),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  /// Purpose: Provide the internal build retention chip helper for this file.
  /// Inputs: `theme`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildRetentionChip(ThemeData theme, AppLocalizations l10n) {
    final labels = {
      3: l10n.intimacyTimerRetention3d,
      7: l10n.intimacyTimerRetention7d,
      14: l10n.intimacyTimerRetention14d,
      -1: l10n.intimacyTimerRetentionForever,
    };

    final currentKey = _retentionDays ?? -1;

    return PopupMenuButton<int>(
      initialValue: currentKey,
      onSelected: (value) async {
        setState(() {
          _retentionDays = value == -1 ? null : value;
          _retentionChanged = true;
          _history = _applyRetention(_history);
          _historyChanged = true;
        });
        await _persistState(historyChanged: true, retentionChanged: true);
      },
      itemBuilder: (_) => labels.entries
          .map((e) => PopupMenuItem(value: e.key, child: Text(e.value)))
          .toList(),
      child: Chip(
        avatar: const Icon(Icons.schedule, size: 16),
        label: Text(labels[currentKey]!, style: const TextStyle(fontSize: 11)),
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        labelPadding: const EdgeInsets.symmetric(horizontal: 4),
      ),
    );
  }
}

class _TimerBody extends StatelessWidget {
  final bool twoPane;
  final Widget timer;
  final List<Widget> history;

  /// Purpose: Create a timer body instance.
  /// Inputs: `twoPane`, `timer`, `history`.
  /// Returns: A new `_TimerBody` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only. The two content slots
  /// are built once by the page and arranged two ways here. `timer` is the
  /// bare stopwatch column; this widget adds its padding and scrolling.
  const _TimerBody({
    required this.twoPane,
    required this.timer,
    required this.history,
  });

  static const _timerPadding = EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 24,
  );

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Stacked, the stopwatch and the history share one scroll view, and
  /// the stopwatch always keeps its natural height: a long history scrolls
  /// below it instead of squeezing it, which used to leave the controls a
  /// sliver on a folded phone's outer screen. Side by side, the stopwatch
  /// scrolls in its own pane and the history scrolls beside it. Both keep the
  /// stopwatch top-aligned and horizontally centred, as before v1.5.5.
  @override
  Widget build(BuildContext context) {
    if (!twoPane || history.isEmpty) {
      return CustomScrollView(
        slivers: [
          SliverPadding(
            padding: _timerPadding,
            sliver: SliverToBoxAdapter(child: Center(child: timer)),
          ),
          SliverList(delegate: SliverChildListDelegate(history)),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.paddingOf(context).bottom),
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: navBarAwarePadding(context, _timerPadding),
            child: Center(child: timer),
          ),
        ),
        const VerticalDivider(width: 1),
        SizedBox(
          width: timerHistoryPaneWidth,
          child: ListView(children: history),
        ),
      ],
    );
  }
}
