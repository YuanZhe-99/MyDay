import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/providers/app_settings.dart';
import '../../../shared/services/auto_sync_service.dart';
import '../../../shared/services/home_widget_service.dart';
import '../../../shared/services/reminder_service.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../../shared/utils/week_grouping.dart';
import '../../../shared/widgets/adaptive_tile_grid.dart';
import '../../../shared/widgets/app_date_picker.dart';
import '../../../shared/widgets/delete_confirm.dart';
import '../../../shared/widgets/unsaved_changes_guard.dart';
import '../../ai/services/insight_prompts.dart';
import '../../ai/services/insight_service.dart';
import '../../ai/widgets/ai_insight_card.dart';
import '../models/weight_record.dart';
import '../services/weight_insight_facts.dart';
import '../services/weight_storage.dart';

/// Identifies the weight summary card wherever the page places it.
///
/// Layout tests assert the summary and the chart's relative positions rather
/// than either block's internal structure; a stable key is what makes that
/// possible without reaching into the widgets themselves.
const weightSummaryKey = ValueKey('weightSummaryCard');

/// Identifies the weight chart section wherever the page places it.
const weightChartKey = ValueKey('weightChartSection');

/// Identifies the weight trend chart, in either arrangement.
///
/// Side by side, the two charts share a `Table` row, so a layout test can
/// assert they align by comparing these two keys' offsets.
const weightTrendChartKey = ValueKey('weightTrendChart');

/// Identifies the body-measurement trend chart, in either arrangement.
const weightMeasurementChartKey = ValueKey('weightMeasurementChart');

/// Identifies the summary card's figure block — the latest weight, the time
/// since it was recorded, and the change over the selected range.
const weightSummaryFigureKey = ValueKey('weightSummaryFigure');

/// Identifies the summary card's stat cells — recent range, BMI, the three
/// measurements, and the waist-hip ratio.
///
/// Wide, these sit beside the figure block rather than under it, which is what
/// the two keys let a layout test check without reaching into the card.
const weightSummaryStatsKey = ValueKey('weightSummaryStats');

const Color _weightChartColor = Color(0xFF1565C0);
const Color _weightTrendChartColor = Color(0xFF2E7D32);
const Color _bustChartColor = Color(0xFFD81B60);
const Color _waistChartColor = Color(0xFFF57C00);
const Color _hipChartColor = Color(0xFF6A1B9A);

/// Purpose: Create a decimal text input formatter with a fixed precision limit.
/// Inputs: `decimalPlaces`.
/// Returns: `TextInputFormatter`.
/// Side effects: None.
/// Notes: Allows temporary empty and decimal-point text while editing.
TextInputFormatter _decimalInputFormatter(int decimalPlaces) {
  return TextInputFormatter.withFunction((oldValue, newValue) {
    if (newValue.text.isEmpty) return newValue;
    final pattern = RegExp('^\\d*\\.?\\d{0,$decimalPlaces}\$');
    return pattern.hasMatch(newValue.text) ? newValue : oldValue;
  });
}

class WeightPage extends ConsumerStatefulWidget {
  /// Purpose: Create a weight page instance.
  /// Inputs: None.
  /// Returns: A new `WeightPage` instance.
  /// Side effects: None.
  /// Notes: None.
  const WeightPage({super.key});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  ConsumerState<WeightPage> createState() => _WeightPageState();
}

enum _ChartRange { oneWeek, oneMonth, threeMonths, sixMonths, oneYear, all }

class _WeightPageState extends ConsumerState<WeightPage> {
  double? _height; // cm
  List<WeightRecord> _records = [];

  /// `_records` sorted newest first; rebuilt lazily after every load or edit.
  List<WeightRecord>? _newestFirstCache;
  bool _loaded = false;
  String? _loadError;
  _ChartRange _chartRange = _ChartRange.oneMonth;

  // Reminder settings
  String _reminderMode = 'none'; // 'none' | 'once' | 'twice'
  TimeOfDay? _weightMorningReminder;
  TimeOfDay? _weightEveningReminder;
  int _reminderGraceMinutes = 180;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    _loadData();
    AutoSyncService.instance.addOnLocalDataChanged(_loadData);
    HomeWidgetLaunch.pending.addListener(_onWidgetLaunch);
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    AutoSyncService.instance.removeOnLocalDataChanged(_loadData);
    HomeWidgetLaunch.pending.removeListener(_onWidgetLaunch);
    super.dispose();
  }

  /// Purpose: Provide the internal load data helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Existing but unreadable weight data is shown as an error and is
  /// never treated as an empty dataset. Reloads disable writes until complete.
  /// Reminder times are gated on `reminderMode` exactly as
  /// `ReminderService._refreshWeightDataFromStorage` gates them, so a file
  /// that still carries times for a disabled mode cannot push them into the
  /// reminder scheduler.
  Future<void> _loadData() async {
    if (_loaded && mounted) setState(() => _loaded = false);
    WeightData? data;
    try {
      data = await WeightStorage.load();
    } catch (e) {
      ReminderService.instance.updateWeightData(records: const []);
      if (!mounted) return;
      setState(() {
        _loadError = e.toString();
        _loaded = true;
      });
      return;
    }
    if (!mounted) return;
    setState(() {
      _loadError = null;
      if (data != null) {
        _height = data.height;
        _records = data.records;
        _newestFirstCache = null;
        _reminderMode = data.reminderMode;
        _weightMorningReminder =
            data.reminderMode != 'none' &&
                data.morningHour != null &&
                data.morningMinute != null
            ? TimeOfDay(hour: data.morningHour!, minute: data.morningMinute!)
            : null;
        _weightEveningReminder =
            data.reminderMode == 'twice' &&
                data.eveningHour != null &&
                data.eveningMinute != null
            ? TimeOfDay(hour: data.eveningHour!, minute: data.eveningMinute!)
            : null;
        _reminderGraceMinutes = data.reminderGraceMinutes;
      }
      _loaded = true;
    });
    _onWidgetLaunch();
    ReminderService.instance.updateWeightData(
      records: _records,
      morningHour: _weightMorningReminder?.hour,
      morningMinute: _weightMorningReminder?.minute,
      eveningHour: _weightEveningReminder?.hour,
      eveningMinute: _weightEveningReminder?.minute,
      reminderGraceMinutes: _reminderGraceMinutes,
    );
  }

  /// Purpose: Provide the internal save data helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Refuses to save while loading or while the weight file is
  /// unreadable so incomplete in-memory state cannot overwrite it.
  Future<void> _saveData() async {
    if (!_loaded) return;
    if (_loadError != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.weightDataWriteBlocked),
          ),
        );
      }
      return;
    }
    await WeightStorage.save(
      WeightData(
        height: _height,
        records: _records,
        reminderMode: _reminderMode,
        morningHour: _weightMorningReminder?.hour,
        morningMinute: _weightMorningReminder?.minute,
        eveningHour: _weightEveningReminder?.hour,
        eveningMinute: _weightEveningReminder?.minute,
        reminderGraceMinutes: _reminderGraceMinutes,
        settingsModifiedAt: DateTime.now().toUtc(),
      ),
    );
    ReminderService.instance.updateWeightData(
      records: _records,
      morningHour: _weightMorningReminder?.hour,
      morningMinute: _weightMorningReminder?.minute,
      eveningHour: _weightEveningReminder?.hour,
      eveningMinute: _weightEveningReminder?.minute,
      reminderGraceMinutes: _reminderGraceMinutes,
    );
    AutoSyncService.instance.notifySaved();
  }

  /// Purpose: Return the records sorted newest first, sorting once per load or edit.
  /// Inputs: None.
  /// Returns: `List<WeightRecord>` shared between callers; do not mutate it.
  /// Side effects: Fills `_newestFirstCache`.
  /// Notes: Internal helper used within this file only. Every write to `_records` must
  /// clear `_newestFirstCache`.
  List<WeightRecord> get _recordsNewestFirst =>
      _newestFirstCache ??= List<WeightRecord>.from(_records)
        ..sort((a, b) => b.datetime.compareTo(a.datetime));

  /// Purpose: Return latest record.
  /// Inputs: None.
  /// Returns: `WeightRecord?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  WeightRecord? get _latestRecord {
    if (_records.isEmpty) return null;
    return _recordsNewestFirst.first;
  }

  /// Purpose: Return current bmi.
  /// Inputs: None.
  /// Returns: `double?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  double? get _currentBMI {
    final latest = _latestRecord;
    if (latest == null) return null;
    return WeightData.calculateBMI(_height, latest.weight);
  }

  /// Weight change over the selected chart range.
  /// Purpose: Return weight change.
  /// Inputs: None.
  /// Returns: `double?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  double? get _weightChange {
    final data = _chartRecords;
    if (data.length < 2) return null;
    return data.last.weight - data.first.weight;
  }

  /// Purpose: Return tracking days.
  /// Inputs: None.
  /// Returns: `int?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  int? get _trackingDays {
    final data = _chartRecords;
    if (data.length < 2) return null;
    return data.last.datetime.difference(data.first.datetime).inDays;
  }

  /// Recent weight range.
  /// Purpose: Return recent range.
  /// Inputs: None.
  /// Returns: `(double, double)?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  (double, double)? get _recentRange {
    if (_records.isEmpty) return null;
    final sorted = _recordsNewestFirst;
    final recent = sorted.take(7).toList();
    final min = recent.map((r) => r.weight).reduce(math.min);
    final max = recent.map((r) => r.weight).reduce(math.max);
    return (min, max);
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Shows a blocking recovery view while weight data is unreadable.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(appSettingsProvider);

    // The gate reads the whole screen's shape; the capacity reads the width the
    // body actually gets, which is the screen less the navigation rail and less
    // the page's own 16 dp horizontal padding on each side.
    final screen = MediaQuery.sizeOf(context);
    final contentWidth = shellContentWidth(screen.width, context: context) - 32;
    final recordCapacity = canSplitLayout(screen.width, screen.height)
        ? columnCapacity(
            contentWidth,
            minItemWidth: weightRecordMinWidth,
            maxColumns: weightRecordMaxColumns,
          )
        : 1;
    final recordColumns = listColumnCount(
      screenWidth: screen.width,
      screenHeight: screen.height,
      contentWidth: contentWidth,
      minItemWidth: weightRecordMinWidth,
      preference: settings.weightListColumns,
      maxColumns: weightRecordMaxColumns,
    );
    // The triple gate: the window must have the shape, the body must have room
    // for two charts side by side, and there must be a chart at all — neither
    // renders below two records, and a summary strip above two blank halves is
    // worse than the stacked layout it would replace.
    final chartsSideBySide =
        canSplitLayout(screen.width, screen.height) &&
        useWeightChartsSideBySide(contentWidth) &&
        _records.length >= 2;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.weightTitle),
        actions: [
          listColumnsButton(
            context,
            preference: settings.weightListColumns,
            capacity: recordCapacity,
            maxColumns: weightRecordMaxColumns,
            onChanged: (value) => ref
                .read(appSettingsProvider.notifier)
                .setWeightListColumns(value),
          ),
          IconButton(
            icon: Icon(
              _reminderMode != 'none'
                  ? Icons.notifications_active
                  : Icons.notifications_none,
            ),
            tooltip: l10n.weightReminder,
            onPressed: _loaded && _loadError == null
                ? _showReminderSettings
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.height),
            tooltip: l10n.weightSetHeight,
            onPressed: _loaded && _loadError == null ? _setHeight : null,
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _WeightDataError(message: _loadError!, onRetry: _loadData)
          : _records.isEmpty
          ? _buildEmptyState(theme, l10n)
          : _buildContent(
              theme,
              l10n,
              settings.weekStartDay,
              chartsSideBySide: chartsSideBySide,
              recordColumns: recordColumns,
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loaded && _loadError == null ? _addRecord : null,
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Purpose: Provide the internal build empty state helper for this file.
  /// Inputs: `theme`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildEmptyState(ThemeData theme, AppLocalizations l10n) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.monitor_weight_outlined,
            size: 64,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.weightNoRecords,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          if (_height == null)
            TextButton(
              onPressed: _setHeight,
              child: Text(l10n.weightSetHeight),
            ),
        ],
      ),
    );
  }

  /// Purpose: Provide the internal build content helper for this file.
  /// Inputs: `theme`, `l10n`, `weekStartDay`, `chartsSideBySide`,
  /// `recordColumns`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. The vertical order is
  /// the same in both arrangements — summary, charts, history — and what the
  /// flag changes is what happens *inside* the first two blocks: the summary
  /// card flattens into a strip with its figures beside its stats, and the two
  /// trend charts move from stacked to side by side. Through v1.4.3 the split
  /// instead put the whole card in a fixed pane beside the whole chart section,
  /// which left the pane empty below the card while both charts queued up in
  /// the other half. The record list stays full width in both arrangements,
  /// because its week headers must span whatever columns the tiles use.
  Widget _buildContent(
    ThemeData theme,
    AppLocalizations l10n,
    int weekStartDay, {
    required bool chartsSideBySide,
    required int recordColumns,
  }) {
    final latest = _latestRecord!;
    final bmi = _currentBMI;
    final change = _weightChange;
    final days = _trackingDays;
    final range = _recentRange;
    final timeSince = _timeSinceLastRecord(latest.datetime, l10n);

    // Keys so the layout tests can assert where these blocks land relative to
    // each other rather than depending on any one's internal structure.
    return ListView(
      children: [
        // ── Summary card (like the reference UI) ──
        KeyedSubtree(
          key: weightSummaryKey,
          child: _buildSummaryCard(
            theme,
            l10n,
            latest,
            bmi,
            change,
            days,
            range,
            timeSince,
            wide: chartsSideBySide,
          ),
        ),
        const SizedBox(height: 16),

        // ── On-device AI insight (v1.5.0) ── empty while AI is off, so the
        // spacing below the summary is unchanged then.
        AiInsightCard(
          module: InsightModule.weight,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          sections: [
            AiInsightSection(l10n.aiWeightTrend, const {'trend', 'advice'}),
            AiInsightSection(l10n.aiWeightBody, const {'body'}),
          ],
          buildRequest: (language, now) {
            final facts = buildWeightInsightFacts(
              now: now,
              heightCm: _height,
              records: _records,
            );
            // A refusal or an empty answer retries once with the v1.5.2
            // prompt before the card says declined (v1.5.4).
            final plain = buildWeightFallbackInsightFacts(
              now: now,
              heightCm: _height,
              records: _records,
            );
            return facts == null
                ? null
                : AiInsightRequest(
                    facts: facts,
                    language: language,
                    now: now,
                    fallbackFacts: plain,
                  );
          },
        ),

        // ── Chart section ──
        KeyedSubtree(
          key: weightChartKey,
          child: _buildChartSection(theme, l10n, sideBySide: chartsSideBySide),
        ),
        const SizedBox(height: 16),

        // ── Today / Recent records ──
        _buildRecordsList(theme, l10n, weekStartDay, recordColumns),
      ],
    );
  }

  /// Purpose: Render the weight/BMI/measurement/waist-hip-ratio summary.
  /// Inputs: Key parameters such as `theme`, `l10n`, `latest`, `bmi`; `wide`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. `wide` flattens the
  /// card into a strip — the figures beside the stats rather than above them —
  /// which is what lets the two trend charts have the width below it.
  Widget _buildSummaryCard(
    ThemeData theme,
    AppLocalizations l10n,
    WeightRecord latest,
    double? bmi,
    double? change,
    int? days,
    (double, double)? range,
    String timeSince, {
    required bool wide,
  }) {
    final effectiveMeasurements = WeightData.effectiveMeasurementsUpTo(
      _records,
      latest.datetime,
    );
    final measurements = _latestMeasurementStats(effectiveMeasurements, l10n);
    final waistHipRatio = WeightData.calculateWaistHipRatio(
      effectiveMeasurements.waistCm,
      effectiveMeasurements.hipCm,
    );
    final stats = [
      if (range != null)
        _buildStatLabel(
          theme,
          l10n.weightRecent,
          '${range.$1.toStringAsFixed(0)}–${range.$2.toStringAsFixed(0)}',
        ),
      if (bmi != null)
        _buildStatLabel(
          theme,
          'BMI',
          bmi.toStringAsFixed(1),
          trailing: _buildBMIBar(theme, bmi),
        ),
      for (final measurement in measurements)
        _buildStatLabel(theme, measurement.$1, measurement.$2),
      if (waistHipRatio != null)
        _buildStatLabel(
          theme,
          l10n.weightWaistHipRatio,
          waistHipRatio.toStringAsFixed(2),
          trailing: _buildWaistHipRatioBar(theme, waistHipRatio),
        ),
    ];

    // Hoisted so the two arrangements cannot show different content, and keyed
    // so the layout tests can ask where they landed relative to each other.
    final figureBlock = Row(
      key: weightSummaryFigureKey,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                timeSince,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Flexible(
                    child: Text(
                      latest.weight.toStringAsFixed(1),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    l10n.weightUnitKg,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (change != null && days != null) ...[
          // Flexible, and the figure ellipsizes: the strip arrangement hands
          // this block a fixed [weightSummaryFigureWidth], narrower than any
          // phone gives it, and a fixed-size block here would overflow the row
          // rather than give ground.
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$days ${l10n.weightDays}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      change < 0
                          ? Icons.arrow_downward
                          : change > 0
                          ? Icons.arrow_upward
                          : Icons.remove,
                      color: change < 0
                          ? theme.colorScheme.primary
                          : change > 0
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurfaceVariant,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        '${change.abs().toStringAsFixed(1)} ${l10n.weightUnitKg}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: change < 0
                              ? theme.colorScheme.primary
                              : change > 0
                              ? theme.colorScheme.error
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
    final statsWrap = Wrap(
      key: weightSummaryStatsKey,
      spacing: 20,
      runSpacing: 12,
      children: stats,
    );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: wide
            ? IntrinsicHeight(
                // The card is a `ListView` child, so its height is unbounded
                // and a `VerticalDivider` would collapse to nothing. Bounding
                // the row is what lets the divider fill it, and it is also what
                // makes `stretch` legal here — a stretch `Row` handed an
                // unbounded height throws instead. Everything inside is text
                // and fixed-size bars, so the extra layout pass is cheap.
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // The figure block is two flexible halves, so it needs a
                    // bounded width before it can sit in another row.
                    SizedBox(
                      width: weightSummaryFigureWidth,
                      child: figureBlock,
                    ),
                    const VerticalDivider(width: 32),
                    Expanded(child: statsWrap),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [figureBlock, const Divider(height: 24), statsWrap],
              ),
      ),
    );
  }

  /// Purpose: Return effective body measurement labels and values.
  /// Inputs: `measurements`, `l10n`.
  /// Returns: `List<(String, String)>`.
  /// Side effects: None.
  /// Notes: Omits fields that do not have a current inherited value.
  List<(String, String)> _latestMeasurementStats(
    EffectiveWeightMeasurements measurements,
    AppLocalizations l10n,
  ) {
    return [
      if (measurements.bustCm != null)
        (l10n.weightBust, '${measurements.bustCm!.toStringAsFixed(1)} cm'),
      if (measurements.waistCm != null)
        (l10n.weightWaist, '${measurements.waistCm!.toStringAsFixed(1)} cm'),
      if (measurements.hipCm != null)
        (l10n.weightHip, '${measurements.hipCm!.toStringAsFixed(1)} cm'),
    ];
  }

  /// Purpose: Provide the internal build stat label helper for this file.
  /// Inputs: `theme`, `label`, `value`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildStatLabel(
    ThemeData theme,
    String label,
    String value, {
    Widget? trailing,
  }) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 88, maxWidth: 168),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 6), trailing],
            ],
          ),
        ],
      ),
    );
  }

  /// Purpose: Provide the internal build bmi bar helper for this file.
  /// Inputs: `theme`, `bmi`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildBMIBar(ThemeData theme, double bmi) {
    // BMI categories: <18.5 underweight, 18.5-25 normal, 25-30 overweight, 30+ obese
    final position = ((bmi - 15) / 25).clamp(0.0, 1.0).toDouble();
    return _buildSegmentedScaleBar(theme, const [
      (Colors.blue, 7),
      (Colors.green, 6),
      (Colors.orange, 5),
      (Colors.red, 7),
    ], position);
  }

  /// Purpose: Build a compact waist-hip ratio category bar.
  /// Inputs: `theme`, `ratio`.
  /// Returns: `Widget`.
  /// Side effects: None.
  /// Notes: Uses universal visual thresholds around 0.80, 0.90, and 1.00.
  Widget _buildWaistHipRatioBar(ThemeData theme, double ratio) {
    final position = ((ratio - 0.65) / 0.45).clamp(0.0, 1.0).toDouble();
    return _buildSegmentedScaleBar(theme, const [
      (Colors.green, 15),
      (Colors.orange, 10),
      (Colors.deepOrange, 10),
      (Colors.red, 10),
    ], position);
  }

  /// Purpose: Build a shared segmented scale bar with a marker.
  /// Inputs: `theme`, `segments`, `position`.
  /// Returns: `Widget`.
  /// Side effects: None.
  /// Notes: `position` is clamped to the visible bar width.
  Widget _buildSegmentedScaleBar(
    ThemeData theme,
    List<(Color, int)> segments,
    double position,
  ) {
    const width = 60.0;
    final markerLeft = (width * position.clamp(0.0, 1.0)) - 2;
    return SizedBox(
      width: width,
      height: 8,
      child: Stack(
        children: [
          Row(
            children: [
              for (var i = 0; i < segments.length; i++)
                Expanded(
                  flex: segments[i].$2,
                  child: Container(
                    decoration: BoxDecoration(
                      color: segments[i].$1.withValues(alpha: 0.6),
                      borderRadius: i == 0
                          ? const BorderRadius.horizontal(
                              left: Radius.circular(4),
                            )
                          : i == segments.length - 1
                          ? const BorderRadius.horizontal(
                              right: Radius.circular(4),
                            )
                          : null,
                    ),
                  ),
                ),
            ],
          ),
          Positioned(
            left: markerLeft,
            top: 0,
            bottom: 0,
            child: Container(
              width: 3,
              decoration: BoxDecoration(
                color: theme.colorScheme.onSurface,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Chart ──

  /// Purpose: Provide the internal build chart section helper for this file.
  /// Inputs: `theme`, `l10n`, `sideBySide`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Renders separate weight and measurement charts that share the range
  /// picker. Stacked, the two queue up vertically and the measurement chart is
  /// the shorter of the two. Side by side they share a `Table` row, so they
  /// align top and bottom however tall each column's header turns out — a
  /// `Row` of `Expanded` columns would leave one chart higher than the other
  /// whenever the range chips wrapped, and `IntrinsicHeight` cannot fix that
  /// because a `LineChart` reports no intrinsic height of its own.
  Widget _buildChartSection(
    ThemeData theme,
    AppLocalizations l10n, {
    required bool sideBySide,
  }) {
    final labels = {
      _ChartRange.oneWeek: '1W',
      _ChartRange.oneMonth: '1M',
      _ChartRange.threeMonths: '3M',
      _ChartRange.sixMonths: '6M',
      _ChartRange.oneYear: '1Y',
      _ChartRange.all: l10n.weightAll,
    };

    // Every block is built once and arranged two ways, so the arrangements can
    // never show different content.
    final weightHeading = Text(
      l10n.weightChart,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
    final rangeChips = Wrap(
      spacing: 4,
      runSpacing: 4,
      children: labels.entries.map((e) {
        return ChoiceChip(
          label: Text(e.value, style: const TextStyle(fontSize: 11)),
          selected: _chartRange == e.key,
          onSelected: (_) => setState(() => _chartRange = e.key),
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          labelPadding: const EdgeInsets.symmetric(horizontal: 6),
        );
      }).toList(),
    );
    final weightLegend = Wrap(
      spacing: 12,
      runSpacing: 6,
      children: [
        _buildChartLegendItem(
          _weightChartColor,
          theme.textTheme.labelSmall,
          l10n.weightTitle,
          trendColor: _weightTrendChartColor,
        ),
      ],
    );
    final measurementHeading = Text(
      l10n.weightMeasurementTrend,
      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    );
    final measurementLegend = Wrap(
      spacing: 12,
      runSpacing: 6,
      children: [
        _buildChartLegendItem(
          _bustChartColor,
          theme.textTheme.labelSmall,
          l10n.weightBust,
        ),
        _buildChartLegendItem(
          _waistChartColor,
          theme.textTheme.labelSmall,
          l10n.weightWaist,
        ),
        _buildChartLegendItem(
          _hipChartColor,
          theme.textTheme.labelSmall,
          l10n.weightHip,
        ),
      ],
    );
    final weightChart = _buildChart(theme, l10n);
    final measurementChart = _buildMeasurementChart(theme, l10n);

    if (!sideBySide) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            weightHeading,
            const SizedBox(height: 8),
            rangeChips,
            const SizedBox(height: 8),
            weightLegend,
            const SizedBox(height: 8),
            SizedBox(key: weightTrendChartKey, height: 220, child: weightChart),
            const SizedBox(height: 16),
            measurementHeading,
            const SizedBox(height: 8),
            measurementLegend,
            const SizedBox(height: 8),
            SizedBox(
              key: weightMeasurementChartKey,
              height: 190,
              child: measurementChart,
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The chips pick the range for both charts and for the summary
          // card's change figures, so side by side they belong above both
          // columns rather than over one of them.
          Row(
            children: [
              weightHeading,
              const SizedBox(width: 16),
              Expanded(child: rangeChips),
            ],
          ),
          const SizedBox(height: 12),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(),
              1: FixedColumnWidth(listTileGap),
              2: FlexColumnWidth(),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.top,
            children: [
              TableRow(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [weightLegend, const SizedBox(height: 8)],
                  ),
                  const SizedBox.shrink(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      measurementHeading,
                      const SizedBox(height: 8),
                      measurementLegend,
                      const SizedBox(height: 8),
                    ],
                  ),
                ],
              ),
              TableRow(
                children: [
                  SizedBox(
                    key: weightTrendChartKey,
                    height: 220,
                    child: weightChart,
                  ),
                  const SizedBox.shrink(),
                  SizedBox(
                    key: weightMeasurementChartKey,
                    height: 220,
                    child: measurementChart,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Purpose: Build a compact line legend item for raw and smoothed series.
  /// Inputs: `color`, `labelStyle`, `label`, `trendColor`.
  /// Returns: `Widget`.
  /// Side effects: None.
  /// Notes: The solid segment represents actual values and the dashed segment represents smoothing.
  Widget _buildChartLegendItem(
    Color color,
    TextStyle? labelStyle,
    String label, {
    Color? trendColor,
  }) {
    final dashedColor = trendColor ?? color;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 10, height: 2, color: color),
        const SizedBox(width: 2),
        Container(width: 4, height: 2, color: dashedColor.withValues(alpha: 0)),
        Container(
          width: 6,
          height: 2,
          color: dashedColor.withValues(alpha: 0.7),
        ),
        const SizedBox(width: 4),
        Text(label, style: labelStyle),
      ],
    );
  }

  /// Purpose: Return chart records.
  /// Inputs: None.
  /// Returns: `List<WeightRecord>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<WeightRecord> get _chartRecords {
    final now = DateTime.now();
    final cutoff = switch (_chartRange) {
      _ChartRange.oneWeek => addCalendarDays(now, -7),
      _ChartRange.oneMonth => _monthsBackClamped(now, 1),
      _ChartRange.threeMonths => _monthsBackClamped(now, 3),
      _ChartRange.sixMonths => _monthsBackClamped(now, 6),
      _ChartRange.oneYear => _monthsBackClamped(now, 12),
      _ChartRange.all => DateTime(2000),
    };
    final filtered = _records.where((r) => r.datetime.isAfter(cutoff)).toList()
      ..sort((a, b) => a.datetime.compareTo(b.datetime));
    return filtered;
  }

  /// Purpose: Return `now` moved back by whole months, clamping the day to the target month.
  /// Inputs: `now`, `months`.
  /// Returns: `DateTime` at local midnight of the target day.
  /// Side effects: None.
  /// Notes: Mar 31 minus one month is Feb 28/29, not Mar 2/3 as `DateTime` overflow would give.
  static DateTime _monthsBackClamped(DateTime now, int months) {
    final firstOfTarget = DateTime(now.year, now.month - months, 1);
    final lastDay = DateTime(
      firstOfTarget.year,
      firstOfTarget.month + 1,
      0,
    ).day;
    return DateTime(
      firstOfTarget.year,
      firstOfTarget.month,
      now.day > lastDay ? lastDay : now.day,
    );
  }

  /// Purpose: Provide the internal build chart helper for this file.
  /// Inputs: `theme`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Shows weight actual values and EWMA smoothing only.
  Widget _buildChart(ThemeData theme, AppLocalizations l10n) {
    final data = _chartRecords;
    if (data.length < 2) {
      return Center(
        child: Text(
          l10n.commonNoData,
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
      );
    }

    final spots = data.asMap().entries.map((e) {
      return FlSpot(
        e.value.datetime.millisecondsSinceEpoch.toDouble(),
        e.value.weight,
      );
    }).toList();

    final allSorted = List<WeightRecord>.from(_records)
      ..sort((a, b) => a.datetime.compareTo(b.datetime));
    final ewmaSpots = _buildWeightEwmaSpots(allSorted, data.first.datetime);

    final minW = data.map((r) => r.weight).reduce(math.min);
    final maxW = data.map((r) => r.weight).reduce(math.max);
    final yPad = math.max((maxW - minW) * 0.2, 0.5);
    final weightMinY = minW - yPad;
    final weightMaxY = maxW + yPad;

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: _weightInterval(maxW - minW),
          getDrawingHorizontalLine: (value) => FlLine(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
            strokeWidth: 0.5,
          ),
          getDrawingVerticalLine: (value) => FlLine(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
            strokeWidth: 0.5,
            dashArray: [4, 4],
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: _dateInterval(data),
              minIncluded: false,
              maxIncluded: false,
              getTitlesWidget: (value, meta) =>
                  _buildDateTitle(theme, data, value, meta, l10n.localeName),
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              interval: _weightInterval(maxW - minW),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  value.toStringAsFixed(maxW - minW <= 2 ? 1 : 0),
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 9,
                    color: _weightChartColor,
                  ),
                ),
              ),
            ),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        minY: weightMinY,
        maxY: weightMaxY,
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: false,
            color: _weightChartColor.withValues(alpha: 0.55),
            barWidth: 1.5,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: _weightChartColor.withValues(alpha: 0.1),
            ),
          ),
          LineChartBarData(
            spots: ewmaSpots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: _weightTrendChartColor,
            barWidth: 2,
            dashArray: [6, 4],
            dotData: const FlDotData(show: false),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (spot) => switch (spot.barIndex) {
              1 => _weightTrendChartColor,
              _ => _weightChartColor,
            },
            getTooltipItems: (spots) => spots.asMap().entries.map((entry) {
              final s = entry.value;
              final date = DateTime.fromMillisecondsSinceEpoch(s.x.toInt());
              return LineTooltipItem(
                '${l10n.weightTitle}: ${s.y.toStringAsFixed(1)} ${l10n.weightUnitKg}\n${DateFormat('MMM d', l10n.localeName).format(date)}',
                const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  /// Purpose: Build the body-measurement trend chart.
  /// Inputs: `theme`, `l10n`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Bust, waist, and hip use centimeters on a shared axis.
  Widget _buildMeasurementChart(ThemeData theme, AppLocalizations l10n) {
    final data = _chartRecords;
    if (data.length < 2) {
      return Center(
        child: Text(
          l10n.commonNoData,
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
      );
    }

    final cutoff = data.first.datetime;
    final timeline = WeightData.effectiveMeasurementTimeline(_records);
    final visibleTimeline = timeline
        .where((point) => !point.datetime.isBefore(cutoff))
        .toList();
    final bustSpots = _buildMeasurementSpots(
      visibleTimeline,
      (point) => point.bustCm,
    );
    final waistSpots = _buildMeasurementSpots(
      visibleTimeline,
      (point) => point.waistCm,
    );
    final hipSpots = _buildMeasurementSpots(
      visibleTimeline,
      (point) => point.hipCm,
    );
    final bustEwmaSpots = _buildMeasurementEwmaSpots(
      timeline,
      cutoff,
      (point) => point.bustCm,
    );
    final waistEwmaSpots = _buildMeasurementEwmaSpots(
      timeline,
      cutoff,
      (point) => point.waistCm,
    );
    final hipEwmaSpots = _buildMeasurementEwmaSpots(
      timeline,
      cutoff,
      (point) => point.hipCm,
    );
    final hasEnoughData = [
      bustSpots,
      waistSpots,
      hipSpots,
    ].any((spots) => spots.length >= 2);
    if (!hasEnoughData) {
      return Center(
        child: Text(
          l10n.commonNoData,
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
      );
    }

    final allSpots = [
      ...bustSpots,
      ...waistSpots,
      ...hipSpots,
      ...bustEwmaSpots,
      ...waistEwmaSpots,
      ...hipEwmaSpots,
    ];
    final (minY, maxY) = _measurementAxisRange(allSpots);

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: true,
          horizontalInterval: _measurementInterval(maxY - minY),
          getDrawingHorizontalLine: (value) => FlLine(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
            strokeWidth: 0.5,
          ),
          getDrawingVerticalLine: (value) => FlLine(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.2),
            strokeWidth: 0.5,
            dashArray: [4, 4],
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: _dateInterval(data),
              minIncluded: false,
              maxIncluded: false,
              getTitlesWidget: (value, meta) =>
                  _buildDateTitle(theme, data, value, meta, l10n.localeName),
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 42,
              interval: _measurementInterval(maxY - minY),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(
                  value.toStringAsFixed(0),
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 9,
                    color: _waistChartColor,
                  ),
                ),
              ),
            ),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        minY: minY,
        maxY: maxY,
        lineBarsData: [
          _buildMeasurementChartLine(bustSpots, _bustChartColor),
          _buildMeasurementChartLine(
            bustEwmaSpots,
            _bustChartColor,
            smoothed: true,
          ),
          _buildMeasurementChartLine(waistSpots, _waistChartColor),
          _buildMeasurementChartLine(
            waistEwmaSpots,
            _waistChartColor,
            smoothed: true,
          ),
          _buildMeasurementChartLine(hipSpots, _hipChartColor),
          _buildMeasurementChartLine(
            hipEwmaSpots,
            _hipChartColor,
            smoothed: true,
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (spot) => switch (spot.barIndex) {
              0 || 1 => _bustChartColor,
              2 || 3 => _waistChartColor,
              _ => _hipChartColor,
            },
            getTooltipItems: (spots) {
              return spots.asMap().entries.map((entry) {
                final s = entry.value;
                if (s.barIndex.isEven) return null;
                final date = DateTime.fromMillisecondsSinceEpoch(s.x.toInt());
                final label = switch (s.barIndex) {
                  1 => l10n.weightBust,
                  3 => l10n.weightWaist,
                  _ => l10n.weightHip,
                };
                return LineTooltipItem(
                  '$label: ${s.y.toStringAsFixed(1)} cm\n${DateFormat('MMM d', l10n.localeName).format(date)}',
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                );
              }).toList();
            },
          ),
        ),
      ),
    );
  }

  /// Purpose: Build a bottom-axis date label for chart titles.
  /// Inputs: `theme`, `data`, `value`, `meta`, and `localeName`.
  /// Returns: `Widget`.
  /// Side effects: None.
  /// Notes: Uses shorter formats for dense ranges to reduce label overlap.
  Widget _buildDateTitle(
    ThemeData theme,
    List<WeightRecord> data,
    double value,
    TitleMeta meta,
    String localeName,
  ) {
    final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
    final spanDays = data.last.datetime.difference(data.first.datetime).inDays;
    final fmt = spanDays > 730
        ? DateFormat('yyyy', localeName)
        : spanDays > 365
        ? DateFormat('M/yy', localeName)
        : DateFormat('M/d', localeName);
    return SideTitleWidget(
      meta: meta,
      child: Text(
        fmt.format(date),
        style: theme.textTheme.labelSmall?.copyWith(fontSize: 9),
      ),
    );
  }

  /// Purpose: Build chart spots for one effective measurement field.
  /// Inputs: `data`, `selectValue`.
  /// Returns: `List<FlSpot>`.
  /// Side effects: None.
  /// Notes: Values are already inherited from previous explicit measurements.
  List<FlSpot> _buildMeasurementSpots(
    List<EffectiveWeightMeasurementPoint> data,
    double? Function(EffectiveWeightMeasurementPoint point) selectValue,
  ) {
    return data
        .map((point) {
          final value = selectValue(point);
          if (value == null) return null;
          return FlSpot(
            point.datetime.millisecondsSinceEpoch.toDouble(),
            value,
          );
        })
        .whereType<FlSpot>()
        .toList();
  }

  /// Purpose: Return a padded centimeter axis range for measurement series.
  /// Inputs: `spots`.
  /// Returns: `(double, double)`.
  /// Side effects: None.
  /// Notes: Uses a minimum visible range so near-identical measurements remain readable.
  (double, double) _measurementAxisRange(List<FlSpot> spots) {
    if (spots.isEmpty) return (0, 1);
    final minCm = spots.map((spot) => spot.y).reduce(math.min);
    final maxCm = spots.map((spot) => spot.y).reduce(math.max);
    final pad = math.max((maxCm - minCm) * 0.15, 2.0);
    final low = math.max(0, minCm - pad);
    return (low.toDouble(), maxCm + pad);
  }

  /// Purpose: Build a body-measurement line for the measurement trend chart.
  /// Inputs: `spots`, `color`, `smoothed`.
  /// Returns: `LineChartBarData`.
  /// Side effects: None.
  /// Notes: Actual values are solid; smoothed values are dashed and curved.
  LineChartBarData _buildMeasurementChartLine(
    List<FlSpot> spots,
    Color color, {
    bool smoothed = false,
  }) {
    return LineChartBarData(
      spots: spots,
      isCurved: smoothed,
      curveSmoothness: 0.3,
      color: smoothed ? color : color.withValues(alpha: 0.45),
      barWidth: smoothed ? 2 : 1.5,
      dashArray: smoothed ? [6, 4] : null,
      dotData: const FlDotData(show: false),
    );
  }

  /// EWMA smoothed weight trend. τ = 7 days half-life.
  /// [allData] must include all records sorted oldest→newest for warm-up accuracy.
  /// Only emits spots for records on or after [visibleFrom].
  /// Purpose: Provide the internal build weight ewma spots helper for this file.
  /// Inputs: `allData`, `visibleFrom`, `halfLifeDays`.
  /// Returns: `List<FlSpot>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<FlSpot> _buildWeightEwmaSpots(
    List<WeightRecord> allData,
    DateTime visibleFrom, {
    double halfLifeDays = 7,
  }) {
    if (allData.isEmpty) return [];
    final tau = halfLifeDays * 86400 * 1000; // in ms
    double ewma = allData.first.weight;
    DateTime prevTime = allData.first.datetime;
    final spots = <FlSpot>[];
    for (final r in allData) {
      final dtMs = r.datetime.difference(prevTime).inMilliseconds.toDouble();
      final alpha = 1.0 - math.exp(-dtMs / tau);
      ewma = alpha * r.weight + (1 - alpha) * ewma;
      if (!r.datetime.isBefore(visibleFrom)) {
        spots.add(FlSpot(r.datetime.millisecondsSinceEpoch.toDouble(), ewma));
      }
      prevTime = r.datetime;
    }
    return spots;
  }

  /// Purpose: Build EWMA smoothed spots for one effective body measurement field.
  /// Inputs: `allData`, `visibleFrom`, `selectValue`, `halfLifeDays`.
  /// Returns: `List<FlSpot>`.
  /// Side effects: None.
  /// Notes: Missing fields are skipped until their first explicit measurement exists.
  List<FlSpot> _buildMeasurementEwmaSpots(
    List<EffectiveWeightMeasurementPoint> allData,
    DateTime visibleFrom,
    double? Function(EffectiveWeightMeasurementPoint point) selectValue, {
    double halfLifeDays = 7,
  }) {
    if (allData.isEmpty) return [];
    final tau = halfLifeDays * 86400 * 1000;
    double? ewma;
    DateTime? prevTime;
    final spots = <FlSpot>[];
    for (final point in allData) {
      final value = selectValue(point);
      if (value == null) continue;
      if (ewma == null || prevTime == null) {
        ewma = value;
      } else {
        final dtMs = point.datetime
            .difference(prevTime)
            .inMilliseconds
            .toDouble();
        final alpha = 1.0 - math.exp(-dtMs / tau);
        ewma = alpha * value + (1 - alpha) * ewma;
      }
      if (!point.datetime.isBefore(visibleFrom)) {
        spots.add(
          FlSpot(point.datetime.millisecondsSinceEpoch.toDouble(), ewma),
        );
      }
      prevTime = point.datetime;
    }
    return spots;
  }

  /// Purpose: Provide the internal weight interval helper for this file.
  /// Inputs: `range`.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _weightInterval(double range) {
    if (range <= 2) return 0.5;
    if (range <= 5) return 1;
    if (range <= 10) return 2;
    return 5;
  }

  /// Purpose: Return a readable y-axis interval for centimeter measurements.
  /// Inputs: `range`.
  /// Returns: `double`.
  /// Side effects: None.
  /// Notes: Keeps measurement labels sparse enough for compact chart heights.
  double _measurementInterval(double range) {
    if (range <= 5) return 1;
    if (range <= 10) return 2;
    if (range <= 25) return 5;
    return 10;
  }

  /// Purpose: Provide the internal date interval helper for this file.
  /// Inputs: `data`.
  /// Returns: `double`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  double _dateInterval(List<WeightRecord> data) {
    if (data.length < 2) return 1;
    final spanMs = data.last.datetime
        .difference(data.first.datetime)
        .inMilliseconds
        .toDouble();
    final spanDays = spanMs / (86400 * 1000);
    // Choose a clean interval in milliseconds based on total span
    const day = 86400 * 1000.0;
    if (spanDays <= 7) return 3 * day;
    if (spanDays <= 30) return 10 * day;
    if (spanDays <= 90) return 30 * day;
    if (spanDays <= 180) return 60 * day;
    if (spanDays <= 365) return 120 * day;
    if (spanDays <= 730) return 240 * day;
    if (spanDays <= 1825) return 365 * day; // annual labels
    return 730 * day; // 2-year labels
  }

  // ── Records list ──

  /// Purpose: Provide the internal build records list helper for this file.
  /// Inputs: `theme`, `l10n`, and `weekStartDay`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildRecordsList(
    ThemeData theme,
    AppLocalizations l10n,
    int weekStartDay,
    int columns,
  ) {
    final sorted = _recordsNewestFirst;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.weightHistory,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ..._buildGroupedRecordTiles(
            theme,
            l10n,
            sorted.take(20).toList(),
            weekStartDay,
            columns,
          ),
          if (sorted.length > 20)
            Center(
              child: TextButton(
                onPressed: () => _showAllRecords(context, weekStartDay),
                child: Text(l10n.weightShowAll),
              ),
            ),
        ],
      ),
    );
  }

  /// Purpose: Provide the internal build grouped record tiles helper for this file.
  /// Inputs: `theme`, `l10n`, `records`, `weekStartDay`, and `columns`.
  /// Returns: `List<Widget>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. Tiles are packed into
  /// rows **inside each week group**, so a week header always spans the full
  /// width and one week's tiles can never sit beside another week's.
  List<Widget> _buildGroupedRecordTiles(
    ThemeData theme,
    AppLocalizations l10n,
    List<WeightRecord> records,
    int weekStartDay,
    int columns,
  ) {
    final groups = groupByWeek(
      records,
      (record) => record.datetime,
      weekStartDay: weekStartDay,
    );
    return [
      for (final group in groups) ...[
        _buildWeekHeader(theme, l10n, group),
        ...adaptiveTileRows(
          columns: columns,
          itemCount: group.items.length,
          itemBuilder: (i) => _buildRecordTile(theme, l10n, group.items[i]),
        ),
      ],
    ];
  }

  /// Purpose: Provide the internal build week header helper for this file.
  /// Inputs: `theme`, `l10n`, `group`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildWeekHeader(
    ThemeData theme,
    AppLocalizations l10n,
    WeekGroup<WeightRecord> group,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(
        l10n.commonWeekGroup(
          group.year,
          group.week,
          formatMonthDayRange(
            group.start,
            group.end,
            localeName: l10n.localeName,
          ),
        ),
        style: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Purpose: Provide the internal build record tile helper for this file.
  /// Inputs: `theme`, `l10n`, `record`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildRecordTile(
    ThemeData theme,
    AppLocalizations l10n,
    WeightRecord record,
  ) {
    final bmi = WeightData.calculateBMI(_height, record.weight);
    final measurements = _formatMeasurements(record, l10n);
    return Dismissible(
      key: ValueKey(record.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: theme.colorScheme.error,
        child: Icon(Icons.delete_outline, color: theme.colorScheme.onError),
      ),
      confirmDismiss: (_) => confirmDelete(
        context,
        AppLocalizations.of(context)!.commonThisRecord,
      ),
      onDismissed: (_) {
        setState(() {
          _records.removeWhere((r) => r.id == record.id);
          _newestFirstCache = null;
        });
        _saveData();
      },
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.monitor_weight_outlined,
            color: theme.colorScheme.onPrimaryContainer,
            size: 20,
          ),
        ),
        title: Text(
          '${record.weight.toStringAsFixed(1)} ${l10n.weightUnitKg}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          [
            DateFormat(
              'MMM d, yyyy  HH:mm',
              l10n.localeName,
            ).format(record.datetime),
            if (bmi != null) 'BMI ${bmi.toStringAsFixed(1)}',
            ?measurements,
            if (record.notes != null && record.notes!.isNotEmpty) record.notes,
          ].join(' · '),
          style: theme.textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        onTap: () => _editRecord(record),
      ),
    );
  }

  /// Purpose: Format optional body measurements for a history row.
  /// Inputs: `record`, `l10n`.
  /// Returns: `String?`.
  /// Side effects: None.
  /// Notes: Omits missing and non-positive measurements.
  String? _formatMeasurements(WeightRecord record, AppLocalizations l10n) {
    final parts = [
      if (record.bustCm != null && record.bustCm! > 0)
        '${l10n.weightBust} ${record.bustCm!.toStringAsFixed(1)} cm',
      if (record.waistCm != null && record.waistCm! > 0)
        '${l10n.weightWaist} ${record.waistCm!.toStringAsFixed(1)} cm',
      if (record.hipCm != null && record.hipCm! > 0)
        '${l10n.weightHip} ${record.hipCm!.toStringAsFixed(1)} cm',
    ];
    if (parts.isEmpty) return null;
    return parts.join(' / ');
  }

  /// Purpose: Provide the internal show all records helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. The sheet is drawn on
  /// the root overlay, so it spans the whole screen **including** the width the
  /// navigation rail occupies — its capacity is therefore measured against the
  /// screen width rather than `shellContentWidth`, unlike the page behind it.
  void _showAllRecords(BuildContext context, int weekStartDay) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final screen = MediaQuery.sizeOf(context);
    final sheetColumns = listColumnCount(
      screenWidth: screen.width,
      screenHeight: screen.height,
      contentWidth: screen.width - 32,
      minItemWidth: weightRecordMinWidth,
      preference: ref.read(appSettingsProvider).weightListColumns,
      maxColumns: weightRecordMaxColumns,
    );
    final sorted = List<WeightRecord>.of(_recordsNewestFirst);
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        builder: (context, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: _buildGroupedRecordTiles(
            theme,
            l10n,
            sorted,
            weekStartDay,
            sheetColumns,
          ),
        ),
      ),
    );
  }

  // ── Actions ──

  /// Purpose: Provide the internal show reminder settings helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. The sheet must be
  /// scroll-controlled and scrollable: a default modal sheet is capped at
  /// 9/16 of the screen height, which clipped the trailing grace-window tile
  /// out of reach in `twice` mode and on short windows or large text scales.
  Future<void> _showReminderSettings() async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: const Icon(Icons.notifications_active),
                      title: Text(l10n.weightReminder),
                    ),
                    const Divider(height: 1),

                    RadioGroup<String>(
                      groupValue: _reminderMode,
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _reminderMode = value;
                          switch (value) {
                            case 'none':
                              _weightMorningReminder = null;
                              _weightEveningReminder = null;
                            case 'once':
                              _weightMorningReminder ??= const TimeOfDay(
                                hour: 8,
                                minute: 0,
                              );
                              _weightEveningReminder = null;
                            case 'twice':
                              _weightMorningReminder ??= const TimeOfDay(
                                hour: 8,
                                minute: 0,
                              );
                              _weightEveningReminder ??= const TimeOfDay(
                                hour: 21,
                                minute: 0,
                              );
                          }
                        });
                        setSheetState(() {});
                        _saveData();
                      },
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Off
                          RadioListTile<String>(
                            value: 'none',
                            title: Text(l10n.weightReminderNone),
                          ),

                          // Once daily
                          RadioListTile<String>(
                            value: 'once',
                            title: Text(l10n.weightReminderOnce),
                          ),

                          // Twice daily
                          RadioListTile<String>(
                            value: 'twice',
                            title: Text(l10n.weightReminderTwice),
                          ),
                        ],
                      ),
                    ),

                    if (_reminderMode != 'none') ...[
                      const Divider(height: 1),

                      // Morning time picker
                      ListTile(
                        leading: const Icon(Icons.wb_sunny_outlined),
                        title: Text(l10n.weightReminderMorning),
                        subtitle: Text(
                          _weightMorningReminder?.format(ctx) ?? '',
                        ),
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: ctx,
                            initialTime:
                                _weightMorningReminder ??
                                const TimeOfDay(hour: 8, minute: 0),
                          );
                          if (picked != null) {
                            setState(() => _weightMorningReminder = picked);
                            setSheetState(() {});
                            _saveData();
                          }
                        },
                      ),

                      if (_reminderMode == 'twice')
                        ListTile(
                          leading: const Icon(Icons.nightlight_outlined),
                          title: Text(l10n.weightReminderEvening),
                          subtitle: Text(
                            _weightEveningReminder?.format(ctx) ?? '',
                          ),
                          onTap: () async {
                            final picked = await showTimePicker(
                              context: ctx,
                              initialTime:
                                  _weightEveningReminder ??
                                  const TimeOfDay(hour: 21, minute: 0),
                            );
                            if (picked != null) {
                              setState(() => _weightEveningReminder = picked);
                              setSheetState(() {});
                              _saveData();
                            }
                          },
                        ),

                      ListTile(
                        leading: const Icon(Icons.timer_off_outlined),
                        title: Text(l10n.weightReminderSkipWindow),
                        subtitle: Text(
                          l10n.weightReminderSkipWindowValue(
                            _formatReminderGraceHours(),
                          ),
                        ),
                        onTap: () => _editReminderGrace(ctx, setSheetState),
                      ),
                    ],
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  /// Purpose: Provide the internal format reminder grace hours helper for this file.
  /// Inputs: None.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _formatReminderGraceHours() {
    final hours = _reminderGraceMinutes / 60;
    return hours == hours.roundToDouble()
        ? hours.toInt().toString()
        : hours.toStringAsFixed(1);
  }

  /// Purpose: Provide the internal edit reminder grace helper for this file.
  /// Inputs: `context`, `setSheetState`.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _editReminderGrace(
    BuildContext context,
    StateSetter setSheetState,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: _formatReminderGraceHours());
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.weightReminderSkipWindow),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [_decimalInputFormatter(1)],
          decoration: InputDecoration(
            labelText: l10n.weightReminderSkipWindowHours,
            suffixText: 'h',
          ),
          onSubmitted: (_) {
            _saveReminderGrace(dialogContext, controller, setSheetState);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () {
              _saveReminderGrace(dialogContext, controller, setSheetState);
            },
            child: Text(l10n.commonSave),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  /// Purpose: Provide the internal save reminder grace helper for this file.
  /// Inputs: `dialogContext`, `controller`, `setSheetState`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _saveReminderGrace(
    BuildContext dialogContext,
    TextEditingController controller,
    StateSetter setSheetState,
  ) {
    final hours = double.tryParse(controller.text.trim());
    if (hours == null || hours < 0 || hours > 24) return;
    Navigator.pop(dialogContext);
    setState(() => _reminderGraceMinutes = (hours * 60).round());
    setSheetState(() {});
    _saveData();
  }

  /// Purpose: Act on a home-screen widget tap that opened this tab.
  /// Inputs: None; reads `HomeWidgetLaunch.pending`.
  /// Returns: None.
  /// Side effects: Consumes the request and opens the matching flow after
  /// the current frame.
  /// Notes: Runs once data has loaded and whenever a new request arrives.
  /// Only `add` is handled; other requests just open the tab.
  void _onWidgetLaunch() {
    if (!mounted || !_loaded || _loadError != null) return;
    final request = HomeWidgetLaunch.take(const {HomeWidgetService.weightKind});
    if (request == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (request.action == 'add') _addRecord();
    });
  }

  /// Purpose: Provide the internal add record helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _addRecord() async {
    final result = await showDialog<WeightRecord>(
      context: context,
      builder: (_) => _WeightRecordDialog(
        height: _height,
        lastWeight: _latestRecord?.weight,
      ),
    );
    if (result != null) {
      setState(() {
        _records.add(result);
        _newestFirstCache = null;
      });
      await _saveData();
    }
  }

  /// Purpose: Open the edit dialog for an existing weight record.
  /// Inputs: `record`.
  /// Returns: `Future<void>`.
  /// Side effects: Updates local records and persists weight data when saved.
  /// Notes: Keeps the original record id and refreshes `modifiedAt`.
  Future<void> _editRecord(WeightRecord record) async {
    final result = await showDialog<WeightRecord>(
      context: context,
      builder: (_) =>
          _WeightRecordDialog(height: _height, initialRecord: record),
    );
    if (result != null) {
      setState(() {
        final index = _records.indexWhere((item) => item.id == record.id);
        if (index >= 0) _records[index] = result;
        _newestFirstCache = null;
      });
      await _saveData();
    }
  }

  /// Purpose: Provide the internal set height helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _setHeight() {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(
      text: _height?.toStringAsFixed(1) ?? '',
    );
    final initialHeightText = controller.text.trim();

    /// Purpose: Save the currently entered height value and close the dialog.
    /// Inputs: `guard`.
    /// Returns: None.
    /// Side effects: Pops the dialog, updates local height state, and persists weight data.
    /// Notes: Internal helper used within this function only.
    void saveHeight(UnsavedChangesController guard) {
      final val = double.tryParse(controller.text.trim());
      if (val != null && val > 0) {
        guard.pop();
        setState(() => _height = val);
        _saveData();
      }
    }

    showDialog(
      context: context,
      builder: (context) => UnsavedChangesGuard(
        hasUnsavedChanges: () => controller.text.trim() != initialHeightText,
        builder: (context, guard) => AlertDialog(
          title: Text(l10n.weightSetHeight),
          content: TextField(
            controller: controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [_decimalInputFormatter(1)],
            decoration: InputDecoration(
              labelText: l10n.weightHeightCm,
              suffixText: 'cm',
            ),
            onSubmitted: (_) {
              saveHeight(guard);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => guard.maybeDiscardAndPop(),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => saveHeight(guard),
              child: Text(l10n.commonSave),
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Provide the internal time since last record helper for this file.
  /// Inputs: `dt`, `l10n`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _timeSinceLastRecord(DateTime dt, AppLocalizations l10n) {
    final diff = DateTime.now().difference(dt);
    if (diff.inDays == 0) return l10n.weightToday;
    if (diff.inDays == 1) return l10n.weightYesterday;
    if (diff.inDays < 7) return '${diff.inDays} ${l10n.weightDaysAgo}';
    final weeks = diff.inDays ~/ 7;
    return '$weeks ${l10n.weightWeeksAgo}';
  }
}

// ── Add/edit weight dialog ──

class _WeightRecordDialog extends StatefulWidget {
  final double? height;
  final double? lastWeight;
  final WeightRecord? initialRecord;

  /// Purpose: Create a weight record dialog instance.
  /// Inputs: Optional `lastWeight` and `initialRecord`.
  /// Returns: A new `_WeightRecordDialog` instance.
  /// Side effects: None.
  /// Notes: Internal helper used for both adding and editing records.
  const _WeightRecordDialog({this.height, this.lastWeight, this.initialRecord});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<_WeightRecordDialog> createState() => _WeightRecordDialogState();
}

class _WeightRecordDialogState extends State<_WeightRecordDialog> {
  late final TextEditingController _weightController;
  late final TextEditingController _bustController;
  late final TextEditingController _waistController;
  late final TextEditingController _hipController;
  late final TextEditingController _noteController;
  late DateTime _date;
  late final String _initialSignature;

  /// Purpose: Return whether this dialog is editing an existing record.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool get _isEditing => widget.initialRecord != null;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    final record = widget.initialRecord;
    _weightController = TextEditingController(
      text:
          record?.weight.toStringAsFixed(1) ??
          widget.lastWeight?.toStringAsFixed(1) ??
          '',
    );
    _bustController = TextEditingController(
      text: _formatInitialMeasurement(record?.bustCm),
    );
    _waistController = TextEditingController(
      text: _formatInitialMeasurement(record?.waistCm),
    );
    _hipController = TextEditingController(
      text: _formatInitialMeasurement(record?.hipCm),
    );
    _noteController = TextEditingController(text: record?.notes ?? '');
    _date = record?.datetime ?? DateTime.now();
    _initialSignature = _signature();
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    _weightController.dispose();
    _bustController.dispose();
    _waistController.dispose();
    _hipController.dispose();
    _noteController.dispose();
    super.dispose();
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
    final bmi = _previewBMI;

    return UnsavedChangesGuard(
      hasUnsavedChanges: _hasUnsavedChanges,
      builder: (context, guard) => Dialog(
        insetPadding: adaptiveDialogInset(context),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEditing ? l10n.weightEditRecord : l10n.weightAddRecord,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Weight input
              TextField(
                controller: _weightController,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [_decimalInputFormatter(1)],
                decoration: InputDecoration(
                  labelText: l10n.weightKg,
                  suffixText: l10n.weightUnitKg,
                  helperText: bmi != null
                      ? 'BMI: ${bmi.toStringAsFixed(1)}'
                      : null,
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) => _submit(guard),
              ),
              const SizedBox(height: 12),

              // Optional body measurements
              Text(
                l10n.weightMeasurements,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _buildMeasurementField(
                      l10n.weightBust,
                      _bustController,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMeasurementField(
                      l10n.weightWaist,
                      _waistController,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildMeasurementField(
                      l10n.weightHip,
                      _hipController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Note
              TextField(
                controller: _noteController,
                decoration: InputDecoration(
                  labelText: l10n.weightNote,
                  hintText: l10n.weightNoteHint,
                ),
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(guard),
              ),
              const SizedBox(height: 12),

              // Date picker
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: Text(DateFormat('yyyy-MM-dd  HH:mm').format(_date)),
                onTap: () async {
                  final pickedDate = await showAppDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now().add(const Duration(days: 1)),
                    title: l10n.commonDate,
                  );
                  if (pickedDate != null && mounted) {
                    final pickedTime = await showTimePicker(
                      // ignore: use_build_context_synchronously
                      context: context,
                      initialTime: TimeOfDay.fromDateTime(_date),
                    );
                    if (!mounted) return;
                    setState(() {
                      final time = pickedTime ?? TimeOfDay.fromDateTime(_date);
                      _date = DateTime(
                        pickedDate.year,
                        pickedDate.month,
                        pickedDate.day,
                        time.hour,
                        time.minute,
                      );
                    });
                  }
                },
              ),
              const SizedBox(height: 16),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => guard.maybeDiscardAndPop(),
                    child: Text(l10n.commonCancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => _submit(guard),
                    child: Text(_isEditing ? l10n.commonSave : l10n.commonAdd),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Purpose: Provide the internal has unsaved changes helper for this file.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  bool _hasUnsavedChanges() => _signature() != _initialSignature;

  /// Purpose: Provide the internal signature helper for this file.
  /// Inputs: None.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _signature() => formSignature([
    _weightController.text.trim(),
    _bustController.text.trim(),
    _waistController.text.trim(),
    _hipController.text.trim(),
    _noteController.text.trim(),
    _date,
  ]);

  /// Purpose: Build one optional measurement input field.
  /// Inputs: `label`, `controller`.
  /// Returns: `Widget`.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Internal helper used within this file only.
  Widget _buildMeasurementField(
    String label,
    TextEditingController controller,
  ) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [_decimalInputFormatter(1)],
      decoration: InputDecoration(labelText: label, suffixText: 'cm'),
      textInputAction: TextInputAction.next,
    );
  }

  /// Purpose: Return preview bmi.
  /// Inputs: None.
  /// Returns: `double?`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  double? get _previewBMI {
    final w = double.tryParse(_weightController.text.trim());
    if (w == null || w <= 0) return null;
    return WeightData.calculateBMI(widget.height, w);
  }

  /// Purpose: Format a persisted measurement value for dialog initialization.
  /// Inputs: `value`.
  /// Returns: `String`.
  /// Side effects: None.
  /// Notes: Non-positive values are treated as absent.
  String _formatInitialMeasurement(double? value) {
    if (value == null || value <= 0) return '';
    return value.toStringAsFixed(1);
  }

  /// Purpose: Parse a positive optional measurement from a text controller.
  /// Inputs: `controller`.
  /// Returns: `double?`.
  /// Side effects: None.
  /// Notes: Empty, zero, negative, and malformed values are stored as absent.
  double? _optionalMeasurement(TextEditingController controller) {
    final value = double.tryParse(controller.text.trim());
    if (value == null || value <= 0) return null;
    return value;
  }

  /// Purpose: Provide the internal submit helper for this file.
  /// Inputs: `guard`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _submit(UnsavedChangesController guard) {
    final weight = double.tryParse(_weightController.text.trim());
    if (weight == null || weight <= 0) return;

    final bustCm = _optionalMeasurement(_bustController);
    final waistCm = _optionalMeasurement(_waistController);
    final hipCm = _optionalMeasurement(_hipController);
    final notes = _noteController.text.trim().isNotEmpty
        ? _noteController.text.trim()
        : null;
    final record =
        widget.initialRecord?.copyWith(
          weight: weight,
          bustCm: bustCm,
          clearBustCm: bustCm == null,
          waistCm: waistCm,
          clearWaistCm: waistCm == null,
          hipCm: hipCm,
          clearHipCm: hipCm == null,
          datetime: _date,
          notes: notes,
          clearNotes: notes == null,
        ) ??
        WeightRecord(
          weight: weight,
          bustCm: bustCm,
          waistCm: waistCm,
          hipCm: hipCm,
          datetime: _date,
          notes: notes,
        );
    guard.pop(record);
  }
}

class _WeightDataError extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  /// Purpose: Show a blocking weight data read error.
  /// Inputs: `message`, `onRetry`.
  /// Returns: A new `_WeightDataError` instance.
  /// Side effects: None.
  /// Notes: Keeps write actions unavailable while the weight JSON is unreadable.
  const _WeightDataError({required this.message, required this.onRetry});

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: navBarAwarePadding(context, const EdgeInsets.all(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_rounded,
              color: theme.colorScheme.error,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.weightDataUnreadableTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.weightDataUnreadableMessage,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            SelectableText(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.weightDataRetry),
            ),
          ],
        ),
      ),
    );
  }
}
