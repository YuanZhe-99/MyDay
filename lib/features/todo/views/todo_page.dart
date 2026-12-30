import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/providers/app_settings.dart';
import '../../../shared/services/auto_sync_service.dart';
import '../../../shared/services/home_widget_service.dart';
import '../../../shared/services/reminder_service.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../../shared/utils/week_grouping.dart';
import '../../../shared/widgets/adaptive_tile_grid.dart';
import '../../ai/services/insight_prompts.dart';
import '../../ai/services/insight_service.dart';
import '../../ai/widgets/ai_insight_card.dart';
import '../../profile/views/profile_avatar.dart';
import '../models/task.dart';
import '../services/todo_insight_facts.dart';
import '../services/todo_storage.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/edit_task_dialog.dart';
import '../widgets/task_section.dart';

class TodoPage extends ConsumerStatefulWidget {
  /// Purpose: Create a todo page instance.
  /// Inputs: None.
  /// Returns: A new `TodoPage` instance.
  /// Side effects: None.
  /// Notes: None.
  const TodoPage({super.key});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  ConsumerState<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends ConsumerState<TodoPage> {
  DateTime _selectedDate = DateTime.now();
  bool _loaded = false;
  String? _loadError;

  // Daily tasks are templates — shown every day, completion tracked per-date
  List<Task> _dailyTemplates = [];

  // One-time tasks with scheduled dates
  List<Task> _oneTimeTasks = [];

  // Per-date completion log for daily templates
  DailyCompletionLog _dailyLog = DailyCompletionLog();

  // Per-date user score for each calendar day
  DailyScoreLog _dailyScores = DailyScoreLog();

  // Reminder state
  TimeOfDay? _morningReminderTime;
  TimeOfDay? _completionReminderTime;
  Map<String, String> _taskSortModes = {};
  Map<String, List<String>> _taskCustomOrders = {};
  DateTime _settingsModifiedAt = DateTime.fromMillisecondsSinceEpoch(0);

  static const _taskSortCreated = 'createdDate';
  static const _taskSortDue = 'dueDate';
  static const _taskSortName = 'name';
  static const _taskSortCustom = 'custom';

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
  /// Notes: Existing but unreadable todo data is shown as an error and is
  /// never treated as an empty dataset. Reloads disable writes until complete.
  Future<void> _loadData() async {
    if (_loaded && mounted) setState(() => _loaded = false);
    TodoData? data;
    try {
      data = await TodoStorage.load();
    } catch (e) {
      ReminderService.instance.updateData(
        dailyTemplates: const [],
        oneTimeTasks: const [],
        dailyLog: DailyCompletionLog(),
      );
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
        _dailyTemplates = data.dailyTemplates;
        _oneTimeTasks = data.oneTimeTasks;
        _dailyLog = data.dailyLog;
        _dailyScores = data.dailyScores;
        _taskSortModes = Map.of(data.taskSortModes);
        _taskCustomOrders = data.taskCustomOrders.map(
          (key, value) => MapEntry(key, List<String>.of(value)),
        );
        _settingsModifiedAt = data.settingsModifiedAt;
        _morningReminderTime =
            data.morningReminderHour != null &&
                data.morningReminderMinute != null
            ? TimeOfDay(
                hour: data.morningReminderHour!,
                minute: data.morningReminderMinute!,
              )
            : null;
        _completionReminderTime =
            data.completionReminderHour != null &&
                data.completionReminderMinute != null
            ? TimeOfDay(
                hour: data.completionReminderHour!,
                minute: data.completionReminderMinute!,
              )
            : null;
      }
      _loaded = true;
    });
    _syncReminders();
    _onWidgetLaunch();
  }

  /// Purpose: Act on a home-screen widget tap that opened this tab.
  /// Inputs: None; reads `HomeWidgetLaunch.pending`.
  /// Returns: None.
  /// Side effects: Consumes the request and opens the matching flow after
  /// the current frame.
  /// Notes: Runs once data has loaded and whenever a new request arrives.
  /// `toggle` switches to today first, so the in-app path (with the
  /// next-occurrence prompt) applies to the widget's day.
  void _onWidgetLaunch() {
    if (!mounted || !_loaded || _loadError != null) return;
    final request = HomeWidgetLaunch.take(const {HomeWidgetService.todoKind});
    if (request == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      switch (request.action) {
        case 'add':
          _addTask();
        case 'toggle':
          setState(() => _selectedDate = DateTime.now());
          final task = [
            ..._dailyForDate,
            ..._routineForDate,
            ..._workForDate,
          ].where((t) => t.id == request.id).firstOrNull;
          if (task != null) _toggleTask(task);
      }
    });
  }

  /// Purpose: Provide the internal save data helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Refuses to save while loading or while the todo file is unreadable
  /// so incomplete in-memory state cannot overwrite it.
  Future<void> _saveData() async {
    if (!_loaded) return;
    if (_loadError != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.todoDataWriteBlocked),
          ),
        );
      }
      return;
    }
    await TodoStorage.save(
      TodoData(
        dailyTemplates: _dailyTemplates,
        oneTimeTasks: _oneTimeTasks,
        dailyLog: _dailyLog,
        dailyScores: _dailyScores,
        morningReminderHour: _morningReminderTime?.hour,
        morningReminderMinute: _morningReminderTime?.minute,
        completionReminderHour: _completionReminderTime?.hour,
        completionReminderMinute: _completionReminderTime?.minute,
        taskSortModes: _taskSortModes,
        taskCustomOrders: _taskCustomOrders,
        settingsModifiedAt: _settingsModifiedAt,
      ),
    );
    _syncReminders();
    AutoSyncService.instance.notifySaved();
  }

  // --- Reminder ---

  /// Purpose: Provide the internal sync reminders helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _syncReminders() {
    ReminderService.instance.updateData(
      dailyTemplates: _dailyTemplates,
      oneTimeTasks: _oneTimeTasks,
      dailyLog: _dailyLog,
      morningReminderTime: _morningReminderTime,
      completionReminderTime: _completionReminderTime,
    );
  }

  /// Purpose: Provide the internal show daily reminder settings helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _showDailyReminderSettings() async {
    await showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    leading: const Icon(Icons.notifications_active),
                    title: Text(
                      AppLocalizations.of(ctx)?.todoDailyReminders ??
                          'Daily Reminders',
                    ),
                  ),
                  const Divider(height: 1),

                  // Morning reminder
                  ListTile(
                    leading: const Icon(Icons.wb_sunny_outlined),
                    title: Text(
                      AppLocalizations.of(ctx)?.todoMorningReminder ??
                          'Morning Plan',
                    ),
                    subtitle: Text(
                      _morningReminderTime != null
                          ? _morningReminderTime!.format(ctx)
                          : AppLocalizations.of(ctx)?.todoRemindReviewHint ??
                                'Remind to review today\'s Todo list',
                    ),
                    trailing: _morningReminderTime != null
                        ? IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 18,
                              color: Theme.of(ctx).colorScheme.error,
                            ),
                            onPressed: () {
                              setState(() => _morningReminderTime = null);
                              setSheetState(() {});
                              _saveData();
                            },
                          )
                        : null,
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: ctx,
                        initialTime:
                            _morningReminderTime ??
                            const TimeOfDay(hour: 8, minute: 0),
                      );
                      if (picked != null) {
                        setState(() => _morningReminderTime = picked);
                        setSheetState(() {});
                        _saveData();
                      }
                    },
                  ),

                  // Completion reminder
                  ListTile(
                    leading: const Icon(Icons.checklist),
                    title: Text(
                      AppLocalizations.of(ctx)?.todoCompletionReminder ??
                          'Completion Check',
                    ),
                    subtitle: Text(
                      _completionReminderTime != null
                          ? _completionReminderTime!.format(ctx)
                          : AppLocalizations.of(ctx)?.todoRemindUndoneHint ??
                                'Remind if tasks are still undone',
                    ),
                    trailing: _completionReminderTime != null
                        ? IconButton(
                            icon: Icon(
                              Icons.close,
                              size: 18,
                              color: Theme.of(ctx).colorScheme.error,
                            ),
                            onPressed: () {
                              setState(() => _completionReminderTime = null);
                              setSheetState(() {});
                              _saveData();
                            },
                          )
                        : null,
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: ctx,
                        initialTime:
                            _completionReminderTime ??
                            const TimeOfDay(hour: 21, minute: 0),
                      );
                      if (picked != null) {
                        setState(() => _completionReminderTime = picked);
                        setSheetState(() {});
                        _saveData();
                      }
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- Helpers ---

  /// Purpose: Provide the internal is same day helper for this file.
  /// Inputs: `a`, `b`.
  /// Returns: `bool`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Purpose: Return is today.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool get _isToday => _isSameDay(_selectedDate, DateTime.now());

  /// Purpose: Return the configured first day of the selected date's week.
  /// Inputs: `weekStartDay`.
  /// Returns: `DateTime`.
  /// Side effects: None.
  /// Notes: Weekday uses Dart's Monday=1 through Sunday=7 numbering.
  DateTime _selectedWeekStart(int weekStartDay) =>
      startOfWeek(_selectedDate, weekStartDay: weekStartDay);

  /// Purpose: Return the seven dates shown in the inline week calendar.
  /// Inputs: `weekStartDay`.
  /// Returns: `List<DateTime>`.
  /// Side effects: None.
  /// Notes: The list always represents the selected date's configured week.
  List<DateTime> _selectedWeekDates(int weekStartDay) {
    final weekStart = _selectedWeekStart(weekStartDay);
    return [for (var i = 0; i < 7; i++) addCalendarDays(weekStart, i)];
  }

  /// Daily tasks for selected date — show template with per-date completion,
  /// filtered by startDate <= selectedDate and (deletedDate == null or deletedDate > selectedDate)
  /// Purpose: Return daily for date.
  /// Inputs: None.
  /// Returns: `List<Task>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<Task> get _dailyForDate {
    final selDate = _dateOnly(_selectedDate);
    final list = _dailyTemplates
        .where((t) {
          final start = _dateOnly(t.startDate ?? t.createdDate);
          return !start.isAfter(selDate) &&
              (t.deletedDate == null ||
                  _dateOnly(t.deletedDate!).isAfter(selDate));
        })
        .map((t) {
          final done = _dailyLog.isCompleted(_selectedDate, t.id);
          // Map subtask completion from per-date log
          var subChanged = false;
          final mappedSubs = t.subtasks.map((s) {
            final subDone = _dailyLog.isSubtaskCompleted(_selectedDate, s.id);
            if (subDone == s.isCompleted) return s;
            subChanged = true;
            return s.copyWith(isCompleted: subDone);
          }).toList();
          final needsCopy = done != t.isCompleted || subChanged;
          return needsCopy
              ? t.copyWith(isCompleted: done, subtasks: mappedSubs)
              : t;
        })
        .toList();
    return _sortTasks(list, TaskType.daily);
  }

  /// Strip time from DateTime for comparison
  /// Purpose: Provide the internal date only helper for this file.
  /// Inputs: `d`.
  /// Returns: `DateTime`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Purpose: Provide the internal task type key helper for this file.
  /// Inputs: `type`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _taskTypeKey(TaskType type) => type.name;

  /// Purpose: Provide the internal task sort mode helper for this file.
  /// Inputs: `type`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _taskSortMode(TaskType type) =>
      _taskSortModes[_taskTypeKey(type)] ?? _taskSortCreated;

  /// Purpose: Provide the internal touch settings helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _touchSettings() {
    _settingsModifiedAt = DateTime.now().toUtc();
  }

  /// Purpose: Provide the internal tasks for type helper for this file.
  /// Inputs: `type`.
  /// Returns: `List<Task>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<Task> _tasksForType(TaskType type) {
    if (type == TaskType.daily) return List.of(_dailyTemplates);
    return _oneTimeTasks.where((t) => t.type == type).toList();
  }

  /// Purpose: Provide the internal compare text helper for this file.
  /// Inputs: `a`, `b`.
  /// Returns: `int`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  int _compareText(String a, String b) =>
      a.toLowerCase().compareTo(b.toLowerCase());

  /// Purpose: Provide the internal compare nullable dates helper for this file.
  /// Inputs: `a`, `b`.
  /// Returns: `int`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  int _compareNullableDates(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  /// Purpose: Provide the internal compare task fallback helper for this file.
  /// Inputs: `a`, `b`.
  /// Returns: `int`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  int _compareTaskFallback(Task a, Task b) {
    final byCreated = a.createdDate.compareTo(b.createdDate);
    if (byCreated != 0) return byCreated;
    return _compareText(a.title, b.title);
  }

  /// Purpose: Provide the internal task due sort date helper for this file.
  /// Inputs: `task`.
  /// Returns: `DateTime?`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  DateTime? _taskDueSortDate(Task task) =>
      task.dueDate ?? task.scheduledDate ?? task.startDate;

  /// Purpose: Provide the internal normalized task order helper for this file.
  /// Inputs: `type`.
  /// Returns: `List<String>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<String> _normalizedTaskOrder(TaskType type) {
    final key = _taskTypeKey(type);
    final allIds = _tasksForType(type).map((t) => t.id).toList();
    final allIdSet = allIds.toSet();
    final seen = <String>{};
    final normalized = <String>[
      for (final id in _taskCustomOrders[key] ?? const <String>[])
        if (allIdSet.contains(id) && seen.add(id)) id,
    ];
    for (final id in allIds) {
      if (seen.add(id)) normalized.add(id);
    }
    return normalized;
  }

  /// Purpose: Provide the internal sort tasks for mode helper for this file.
  /// Inputs: `tasks`, `type`, `mode`.
  /// Returns: `List<Task>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<Task> _sortTasksForMode(List<Task> tasks, TaskType type, String mode) {
    final list = List<Task>.of(tasks);
    switch (mode) {
      case _taskSortDue:
        list.sort((a, b) {
          final byDate = _compareNullableDates(
            _taskDueSortDate(a),
            _taskDueSortDate(b),
          );
          return byDate != 0 ? byDate : _compareTaskFallback(a, b);
        });
      case _taskSortName:
        list.sort((a, b) {
          final byName = _compareText(a.title, b.title);
          return byName != 0 ? byName : _compareTaskFallback(a, b);
        });
      case _taskSortCustom:
        final order = _normalizedTaskOrder(type);
        final fallbackIndex = order.length;
        // First occurrence wins, matching the former `indexOf` lookup.
        final positions = <String, int>{};
        for (var i = 0; i < order.length; i++) {
          positions.putIfAbsent(order[i], () => i);
        }
        list.sort((a, b) {
          final ai = positions[a.id] ?? fallbackIndex;
          final bi = positions[b.id] ?? fallbackIndex;
          final byOrder = ai.compareTo(bi);
          return byOrder != 0 ? byOrder : _compareTaskFallback(a, b);
        });
      case _taskSortCreated:
      default:
        list.sort(_compareTaskFallback);
    }
    return list;
  }

  /// Purpose: Provide the internal sort tasks helper for this file.
  /// Inputs: `tasks`, `type`.
  /// Returns: `List<Task>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  List<Task> _sortTasks(List<Task> tasks, TaskType type) =>
      _sortTasksForMode(tasks, type, _taskSortMode(type));

  /// Purpose: Provide the internal append task to custom order if needed helper for this file.
  /// Inputs: `task`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _appendTaskToCustomOrderIfNeeded(Task task) {
    if (_taskSortMode(task.type) != _taskSortCustom) return;
    _taskCustomOrders[_taskTypeKey(task.type)] = _normalizedTaskOrder(
      task.type,
    );
    _touchSettings();
  }

  /// Purpose: Provide the internal remove task from custom orders helper for this file.
  /// Inputs: `taskId`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _removeTaskFromCustomOrders(String taskId) {
    var changed = false;
    for (final entry in _taskCustomOrders.entries) {
      changed = entry.value.remove(taskId) || changed;
    }
    if (changed) _touchSettings();
  }

  /// Purpose: Provide the internal on task sort mode changed helper for this file.
  /// Inputs: `type`, `mode`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _onTaskSortModeChanged(TaskType type, String mode) {
    final key = _taskTypeKey(type);
    setState(() {
      final currentMode = _taskSortMode(type);
      if (mode == _taskSortCustom && !_taskCustomOrders.containsKey(key)) {
        _taskCustomOrders[key] = _sortTasksForMode(
          _tasksForType(type),
          type,
          currentMode,
        ).map((t) => t.id).toList();
      }
      _taskSortModes[key] = mode;
      if (mode == _taskSortCustom) {
        _taskCustomOrders[key] = _normalizedTaskOrder(type);
      }
      _touchSettings();
    });
    _saveData();
  }

  /// Purpose: Provide the internal on task reorder helper for this file.
  /// Inputs: `type`, `visibleTasks`, `oldIndex`, `newIndex`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _onTaskReorder(
    TaskType type,
    List<Task> visibleTasks,
    int oldIndex,
    int newIndex,
  ) {
    if (newIndex > oldIndex) newIndex--;
    final key = _taskTypeKey(type);
    final visibleIds = visibleTasks.map((t) => t.id).toList();
    if (oldIndex < 0 ||
        oldIndex >= visibleIds.length ||
        newIndex < 0 ||
        newIndex > visibleIds.length) {
      return;
    }

    final reorderedVisible = List<String>.of(visibleIds);
    final moved = reorderedVisible.removeAt(oldIndex);
    reorderedVisible.insert(newIndex, moved);

    setState(() {
      final visibleSet = visibleIds.toSet();
      final order = _normalizedTaskOrder(type);
      var replacementIndex = 0;
      _taskCustomOrders[key] = [
        for (final id in order)
          if (visibleSet.contains(id))
            reorderedVisible[replacementIndex++]
          else
            id,
      ];
      _taskSortModes[key] = _taskSortCustom;
      _touchSettings();
    });
    _saveData();
  }

  /// Whether a one-time task should be visible on the selected date:
  /// - Completed: show on scheduledDate AND completedDate, not in between
  /// - Not completed: show from scheduledDate through today (carry forward)
  /// Purpose: Provide the internal one time visible on date helper for this file.
  /// Inputs: `t`.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool _oneTimeVisibleOnDate(Task t) {
    if (t.scheduledDate == null) return false;
    final selDate = _dateOnly(_selectedDate);
    final sched = _dateOnly(t.scheduledDate!);
    if (t.isCompleted && t.completedDate != null) {
      final completed = _dateOnly(t.completedDate!);
      return _isSameDay(selDate, sched) || _isSameDay(selDate, completed);
    }
    // Not completed: show on exact scheduled date (even if future),
    // or carry forward from scheduled date through today
    final today = _dateOnly(DateTime.now());
    return _isSameDay(selDate, sched) ||
        (!sched.isAfter(selDate) && !selDate.isAfter(today));
  }

  /// One-time routine tasks for selected date
  /// Purpose: Return routine for date.
  /// Inputs: None.
  /// Returns: `List<Task>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<Task> get _routineForDate {
    final list = _oneTimeTasks
        .where(
          (t) => t.type == TaskType.routineOnce && _oneTimeVisibleOnDate(t),
        )
        .toList();
    return _sortTasks(list, TaskType.routineOnce);
  }

  /// One-time work tasks for selected date
  /// Purpose: Return work for date.
  /// Inputs: None.
  /// Returns: `List<Task>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<Task> get _workForDate {
    final list = _oneTimeTasks
        .where((t) => t.type == TaskType.workOnce && _oneTimeVisibleOnDate(t))
        .toList();
    return _sortTasks(list, TaskType.workOnce);
  }

  // --- Calendar helpers ---

  /// Daily templates visible on a given date (respects startDate/deletedDate)
  /// Purpose: Provide the internal daily templates for date helper for this file.
  /// Inputs: `date`.
  /// Returns: `List<Task>`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  List<Task> _dailyTemplatesForDate(DateTime date) {
    final d = _dateOnly(date);
    return _dailyTemplates.where((t) {
      final start = _dateOnly(t.startDate ?? t.createdDate);
      return !start.isAfter(d) &&
          (t.deletedDate == null || _dateOnly(t.deletedDate!).isAfter(d));
    }).toList();
  }

  /// Purpose: Provide the internal all daily completed on helper for this file.
  /// Inputs: `date`.
  /// Returns: `bool`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  bool _allDailyCompletedOn(DateTime date) {
    final templates = _dailyTemplatesForDate(date);
    if (templates.isEmpty) return false;
    for (final t in templates) {
      if (!_dailyLog.isCompleted(date, t.id)) return false;
    }
    return true;
  }

  /// Purpose: Provide the internal all tasks completed on helper for this file.
  /// Inputs: `date`.
  /// Returns: `bool`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  bool _allTasksCompletedOn(DateTime date) {
    if (!_allDailyCompletedOn(date)) return false;
    final selDate = _dateOnly(date);
    for (final t in _oneTimeTasks) {
      if (t.scheduledDate == null) continue;
      final sched = _dateOnly(t.scheduledDate!);
      bool visible;
      if (t.isCompleted && t.completedDate != null) {
        final completed = _dateOnly(t.completedDate!);
        visible = _isSameDay(selDate, sched) || _isSameDay(selDate, completed);
      } else {
        final today = _dateOnly(DateTime.now());
        visible = !sched.isAfter(selDate) && !selDate.isAfter(today);
      }
      if (visible && !t.isCompleted) return false;
    }
    return true;
  }

  /// Purpose: Provide the internal some daily completed on helper for this file.
  /// Inputs: `date`.
  /// Returns: `bool`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  bool _someDailyCompletedOn(DateTime date) {
    final templates = _dailyTemplatesForDate(date);
    if (templates.isEmpty) return false;
    bool anyDone = false;
    bool allDone = true;
    for (final t in templates) {
      if (_dailyLog.isCompleted(date, t.id)) {
        anyDone = true;
      } else {
        allDone = false;
      }
    }
    return anyDone && !allDone;
  }

  /// Purpose: Check whether a future date has one-time tasks scheduled exactly on it.
  /// Inputs: `date`.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Daily templates and carried-forward overdue one-time tasks are intentionally ignored.
  bool _hasFutureScheduledOneTimeTask(DateTime date) {
    final target = _dateOnly(date);
    final today = _dateOnly(DateTime.now());
    if (!target.isAfter(today)) return false;
    return _oneTimeTasks.any((t) {
      if (t.type == TaskType.daily || t.scheduledDate == null) return false;
      return _isSameDay(_dateOnly(t.scheduledDate!), target);
    });
  }

  /// Purpose: Open the full Todo calendar page and apply the picked date.
  /// Inputs: `weekStartDay`.
  /// Returns: `Future<void>`.
  /// Side effects: Pushes a route and may update the selected date.
  /// Notes: Date taps on the calendar page return directly to this Todo page.
  Future<void> _showCalendar(int weekStartDay) async {
    final picked = await Navigator.push<DateTime>(
      context,
      MaterialPageRoute(
        builder: (_) => _TodoCalendarPage(
          selectedDate: _selectedDate,
          weekStartDay: weekStartDay,
          dailyScores: _dailyScores,
          allDailyCompleted: _allDailyCompletedOn,
          allTasksCompleted: _allTasksCompletedOn,
          someDailyCompleted: _someDailyCompletedOn,
          hasFutureScheduledOneTimeTask: _hasFutureScheduledOneTimeTask,
        ),
      ),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  // --- Actions ---

  /// Purpose: Provide the internal change date helper for this file.
  /// Inputs: `delta`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _changeDate(int delta) {
    setState(() {
      _selectedDate = addCalendarDays(_selectedDate, delta);
    });
  }

  /// Purpose: Update the score assigned to the selected calendar day.
  /// Inputs: `score`, `save`.
  /// Returns: None.
  /// Side effects: Mutates the daily score log, refreshes UI, and may save todo data.
  /// Notes: Scores are clamped by `DailyScoreLog` before being stored.
  void _setDailyScore(int score, {bool save = true}) {
    setState(() {
      _dailyScores.setScore(
        _selectedDate,
        score,
        modifiedAt: DateTime.now().toUtc(),
      );
    });
    if (save) _saveData();
  }

  /// Purpose: Provide the internal toggle task helper for this file.
  /// Inputs: `task`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _toggleTask(Task task) {
    Task? completedWithRecurrence;
    setState(() {
      if (task.type == TaskType.daily) {
        // Toggle per-date completion
        _dailyLog.toggle(_selectedDate, task.id);
        // Auto-complete / uncomplete subtasks to match
        final nowCompleted = _dailyLog.isCompleted(_selectedDate, task.id);
        // Find the template to get subtask IDs
        final tpl = _dailyTemplates.firstWhere(
          (t) => t.id == task.id,
          orElse: () => task,
        );
        if (tpl.subtasks.isNotEmpty) {
          _dailyLog.setSubtasksCompleted(
            _selectedDate,
            tpl.subtasks.map((s) => s.id),
            nowCompleted,
          );
        }
      } else {
        // One-time task: toggle permanent completion
        final index = _oneTimeTasks.indexWhere((t) => t.id == task.id);
        if (index != -1) {
          final t = _oneTimeTasks[index];
          final nowCompleting = !t.isCompleted;
          // Auto-complete / uncomplete subtasks
          final updatedSubs = t.subtasks
              .map((s) => s.copyWith(isCompleted: nowCompleting))
              .toList();
          // Must construct directly to allow clearing completedDate to null
          _oneTimeTasks[index] = Task(
            id: t.id,
            title: t.title,
            note: t.note,
            emoji: t.emoji,
            type: t.type,
            isCompleted: nowCompleting,
            reminderTime: t.reminderTime,
            subtasks: updatedSubs,
            createdDate: t.createdDate,
            completedDate: nowCompleting ? _selectedDate : null,
            scheduledDate: t.scheduledDate,
            deletedDate: t.deletedDate,
            startDate: t.startDate,
            dueDate: t.dueDate,
            recurrence: t.recurrence,
          );
          if (nowCompleting && t.recurrence != null) {
            completedWithRecurrence = _oneTimeTasks[index];
          }
        }
      }
    });
    _saveData();
    if (completedWithRecurrence != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _offerNextOccurrence(completedWithRecurrence!);
      });
    }
  }

  /// Purpose: Provide the internal offer next occurrence helper for this file.
  /// Inputs: `completedTask`.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _offerNextOccurrence(Task completedTask) async {
    final l10n = AppLocalizations.of(context)!;
    final nextDate = completedTask.recurrence!.nextDate(
      completedTask.scheduledDate ?? completedTask.createdDate,
    );
    final nextTask = Task(
      title: completedTask.title,
      note: completedTask.note,
      emoji: completedTask.emoji,
      type: completedTask.type,
      subtasks: completedTask.subtasks
          .map((s) => SubTask(title: s.title))
          .toList(),
      scheduledDate: nextDate,
      reminderTime: completedTask.reminderTime,
      recurrence: completedTask.recurrence,
    );
    final task = await showDialog<Task>(
      context: context,
      builder: (_) => AddTaskDialog(
        defaultDate: nextDate,
        initialTask: nextTask,
        dialogTitle: l10n.todoNextOccurrence,
      ),
    );
    if (task != null && mounted) {
      setState(() {
        _oneTimeTasks.add(task);
        _appendTaskToCustomOrderIfNeeded(task);
      });
      _saveData();
    }
  }

  /// Purpose: Provide the internal delete task helper for this file.
  /// Inputs: `task`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _deleteTask(Task task) {
    setState(() {
      if (task.type == TaskType.daily) {
        final index = _dailyTemplates.indexWhere((t) => t.id == task.id);
        if (index != -1) {
          final t = _dailyTemplates[index];
          final start = _dateOnly(t.startDate ?? t.createdDate);
          final delDate = _dateOnly(_selectedDate);
          if (_isSameDay(start, delDate)) {
            // Same day as start — permanently remove
            _removeTaskFromCustomOrders(task.id);
            _dailyTemplates.removeAt(index);
          } else {
            // Soft-delete: set deletedDate so it stops showing from this date onward
            _dailyTemplates[index] = t.copyWith(deletedDate: _selectedDate);
          }
        }
      } else {
        _removeTaskFromCustomOrders(task.id);
        _oneTimeTasks.removeWhere((t) => t.id == task.id);
      }
    });
    _saveData();
  }

  /// Purpose: Provide the internal toggle subtask helper for this file.
  /// Inputs: `task`, `subtask`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _toggleSubtask(Task task, SubTask subtask) {
    setState(() {
      if (task.type == TaskType.daily) {
        // Daily tasks: per-date subtask completion
        _dailyLog.toggleSubtask(_selectedDate, subtask.id);
      } else {
        // One-time tasks: toggle on the task directly
        final taskIndex = _oneTimeTasks.indexWhere((t) => t.id == task.id);
        if (taskIndex == -1) return;
        final subs = _oneTimeTasks[taskIndex].subtasks.map((s) {
          if (s.id == subtask.id) {
            return s.copyWith(isCompleted: !s.isCompleted);
          }
          return s;
        }).toList();
        _oneTimeTasks[taskIndex] = _oneTimeTasks[taskIndex].copyWith(
          subtasks: subs,
        );
      }
    });
    _saveData();
  }

  /// Purpose: Provide the internal add task helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _addTask() async {
    final task = await showDialog<Task>(
      context: context,
      builder: (_) => AddTaskDialog(defaultDate: _selectedDate),
    );
    if (task != null) {
      setState(() {
        if (task.type == TaskType.daily) {
          _dailyTemplates.add(task);
        } else {
          _oneTimeTasks.add(task);
        }
        _appendTaskToCustomOrderIfNeeded(task);
      });
      _saveData();
    }
  }

  /// Purpose: Provide the internal edit task helper for this file.
  /// Inputs: `task`.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _editTask(Task task) async {
    // Find the original template (un-mapped) for daily tasks
    final originalTask = task.type == TaskType.daily
        ? _dailyTemplates.firstWhere((t) => t.id == task.id, orElse: () => task)
        : task;
    bool permanentlyDeleted = false;
    final updated = await showDialog<Task>(
      context: context,
      builder: (_) => EditTaskDialog(
        task: originalTask,
        onPermanentDelete: originalTask.deletedDate != null
            ? () {
                permanentlyDeleted = true;
                setState(() {
                  _dailyTemplates.removeWhere((t) => t.id == originalTask.id);
                });
                _saveData();
              }
            : null,
      ),
    );
    if (updated != null && !permanentlyDeleted) {
      setState(() {
        if (task.type == TaskType.daily) {
          final index = _dailyTemplates.indexWhere((t) => t.id == updated.id);
          if (index != -1) _dailyTemplates[index] = updated;
        } else {
          final index = _oneTimeTasks.indexWhere((t) => t.id == updated.id);
          if (index != -1) _oneTimeTasks[index] = updated;
        }
      });
      _saveData();
    }
  }

  /// Purpose: Build the inline calendar for the selected date's week.
  /// Inputs: `theme`, `l10n`, and `weekStartDay`.
  /// Returns: A widget showing seven selectable day cells plus calendar controls.
  /// Side effects: Creates UI widgets and wires date-selection callbacks.
  /// Notes: The full month calendar is available from the calendar icon.
  Widget _buildWeekCalendar(
    ThemeData theme,
    AppLocalizations l10n,
    int weekStartDay,
  ) {
    final dateFormat = DateFormat('yyyy-MM-dd (EEE)', l10n.localeName);
    final compactDateFormat = DateFormat('MM/dd', l10n.localeName);
    final weekStart = _selectedWeekStart(weekStartDay);
    final weekEnd = addCalendarDays(weekStart, 6);
    final range =
        '${compactDateFormat.format(weekStart)} - '
        '${compactDateFormat.format(weekEnd)}';

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => _changeDate(-7),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDate = DateTime.now();
                    });
                  },
                  child: Column(
                    children: [
                      Text(
                        dateFormat.format(_selectedDate),
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _isToday ? range : l10n.todoTapReturnToday,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: _isToday
                              ? theme.colorScheme.onSurfaceVariant
                              : theme.colorScheme.primary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.calendar_month),
                onPressed: () => _showCalendar(weekStartDay),
                tooltip: l10n.todoCalendar,
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => _changeDate(7),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              for (final date in _selectedWeekDates(weekStartDay))
                _buildWeekDayCell(date, theme, l10n),
            ],
          ),
        ],
      ),
    );
  }

  /// Purpose: Build one selectable day in the inline week calendar.
  /// Inputs: `date`, `theme`, `l10n`.
  /// Returns: A widget representing one day cell.
  /// Side effects: Creates UI widgets and may change the selected date when tapped.
  /// Notes: Reuses the same completion and scheduled-task markers as the month calendar.
  Widget _buildWeekDayCell(
    DateTime date,
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final isSelected = _isSameDay(date, _selectedDate);
    final isToday = _isSameDay(date, DateTime.now());
    final allDone = _allTasksCompletedOn(date);
    final dailyDone = _allDailyCompletedOn(date);
    final someDone = _someDailyCompletedOn(date);
    final hasScheduledTodo = _hasFutureScheduledOneTimeTask(date);
    final hasMarkers = allDone || dailyDone || someDone || hasScheduledTodo;
    final colorScheme = theme.colorScheme;

    Color? backgroundColor;
    if (isSelected) {
      backgroundColor = colorScheme.primaryContainer;
    } else if (allDone) {
      backgroundColor = colorScheme.primary.withValues(alpha: 0.12);
    }

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Material(
          color: backgroundColor ?? Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: isToday
                ? BorderSide(color: colorScheme.primary, width: 1.5)
                : BorderSide.none,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _selectedDate = date),
            child: SizedBox(
              height: 64,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    localizedWeekdayLabel(date.weekday, l10n.localeName),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${date.day}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: isSelected || isToday
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: allDone && !isSelected
                          ? colorScheme.primary
                          : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  SizedBox(
                    height: 10,
                    child: hasMarkers
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (allDone)
                                Icon(
                                  Icons.check_circle,
                                  size: 9,
                                  color: colorScheme.primary,
                                )
                              else if (dailyDone)
                                Icon(
                                  Icons.circle,
                                  size: 7,
                                  color: colorScheme.tertiary,
                                )
                              else if (someDone)
                                Icon(
                                  Icons.circle,
                                  size: 7,
                                  color: colorScheme.outline,
                                ),
                              if ((allDone || dailyDone || someDone) &&
                                  hasScheduledTodo)
                                const SizedBox(width: 2),
                              if (hasScheduledTodo)
                                Icon(
                                  Icons.event_note,
                                  size: 9,
                                  color: colorScheme.secondary,
                                ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Purpose: Build the score editor shown at the bottom of the todo list.
  /// Inputs: `theme`, `l10n`.
  /// Returns: A widget for viewing and editing the selected day's score.
  /// Side effects: Creates UI widgets and wires score-edit callbacks.
  /// Notes: The score is for the whole selected day, not only todo completion.
  Widget _buildDailyScoreCard(ThemeData theme, AppLocalizations l10n) {
    final score = _dailyScores.scoreFor(_selectedDate);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 18, 16, 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.stars_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.todoDailyScore,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '$score',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: score == 0
                        ? theme.colorScheme.onSurfaceVariant
                        : score > 0
                        ? theme.colorScheme.primary
                        : theme.colorScheme.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              l10n.todoDailyScoreHint,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                IconButton.outlined(
                  icon: const Icon(Icons.remove),
                  onPressed: score <= DailyScoreLog.minScore
                      ? null
                      : () => _setDailyScore(score - 1),
                ),
                Expanded(
                  child: Slider(
                    value: score.toDouble(),
                    min: DailyScoreLog.minScore.toDouble(),
                    max: DailyScoreLog.maxScore.toDouble(),
                    divisions: DailyScoreLog.maxScore - DailyScoreLog.minScore,
                    label: '$score',
                    onChanged: (value) {
                      final nextScore = value.round();
                      if (nextScore == score) return;
                      _setDailyScore(nextScore, save: false);
                    },
                    onChangeEnd: (value) => _saveData(),
                  ),
                ),
                IconButton.outlined(
                  icon: const Icon(Icons.add),
                  onPressed: score >= DailyScoreLog.maxScore
                      ? null
                      : () => _setDailyScore(score + 1),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${DailyScoreLog.minScore}',
                  style: theme.textTheme.labelSmall,
                ),
                Text('0', style: theme.textTheme.labelSmall),
                Text(
                  '+${DailyScoreLog.maxScore}',
                  style: theme.textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Shows a blocking recovery view while todo data is unreadable.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(appSettingsProvider);

    // The gate reads the whole screen's shape; the capacity reads the width the
    // sections actually get, which is the screen less the navigation rail when
    // the shell is showing one. See doc/en-us/adaptive-layout.md.
    final screen = MediaQuery.sizeOf(context);
    final contentWidth = shellContentWidth(screen.width, context: context);
    final sectionCapacity = canSplitLayout(screen.width, screen.height)
        ? columnCapacity(
            contentWidth,
            minItemWidth: taskSectionMinWidth,
            maxColumns: taskSectionMaxColumns,
          )
        : 1;
    final sectionColumns = listColumnCount(
      screenWidth: screen.width,
      screenHeight: screen.height,
      contentWidth: contentWidth,
      minItemWidth: taskSectionMinWidth,
      preference: settings.todoSectionColumns,
      maxColumns: taskSectionMaxColumns,
    );

    return Scaffold(
      appBar: AppBar(
        // The profile avatar sits left of the title (1.6.0) on this page only;
        // it opens Settings, whose header edits the name and avatar.
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 8),
          child: IconButton(
            tooltip: l10n.profileOpenSettings,
            onPressed: () => context.go('/settings'),
            icon: const ProfileAvatar(radius: 16),
          ),
        ),
        title: Text(l10n.navTodo),
        actions: [
          listColumnsButton(
            context,
            preference: settings.todoSectionColumns,
            capacity: sectionCapacity,
            maxColumns: taskSectionMaxColumns,
            onChanged: (value) => ref
                .read(appSettingsProvider.notifier)
                .setTodoSectionColumns(value),
          ),
          IconButton(
            icon: Icon(
              Icons.notifications_outlined,
              color:
                  (_morningReminderTime != null ||
                      _completionReminderTime != null)
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
            tooltip: l10n.todoDailyReminders,
            onPressed: _loaded && _loadError == null
                ? _showDailyReminderSettings
                : null,
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _TodoDataError(message: _loadError!, onRetry: _loadData)
          : Column(
              children: [
                _buildWeekCalendar(theme, l10n, settings.weekStartDay),
                const Divider(height: 1),

                // Task list: 3 sections, in one column or side by side
                Expanded(child: _buildTaskArea(theme, l10n, sectionColumns)),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loaded && _loadError == null ? _addTask : null,
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Purpose: Build today's on-device AI insight card.
  /// Inputs: None; reads the page's loaded task state.
  /// Returns: `Widget` — empty while AI is off or unsupported.
  /// Side effects: None directly; the card may run the model.
  /// Notes: Internal helper used within this file only. Only built for
  /// today; the card picks plan / progress / review by the time of day.
  Widget _buildAiCard() => AiInsightCard(
    module: InsightModule.todo,
    margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
    buildRequest: (language, now) {
      final facts = buildTodoInsightFacts(
        now: now,
        dailyTemplates: _dailyTemplates,
        oneTimeTasks: _oneTimeTasks,
        dailyLog: _dailyLog,
        dailyScores: _dailyScores,
      );
      if (facts == null) return null;
      // Second try without task titles, for a model that declines or
      // returns nothing for the titled facts (v1.5.1).
      final plain = buildTodoInsightFacts(
        now: now,
        dailyTemplates: _dailyTemplates,
        oneTimeTasks: _oneTimeTasks,
        dailyLog: _dailyLog,
        dailyScores: _dailyScores,
        includeTitles: false,
      );
      return AiInsightRequest(
        facts: facts,
        language: language,
        now: now,
        fallbackFacts: plain,
      );
    },
  );

  /// Purpose: Build the task area, in one column or several side by side.
  /// Inputs: `theme`, `l10n`, `columns` — the resolved section-column count.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. The unit here is the
  /// **section**, not the tile: each `TaskSectionWidget` wraps a shrink-wrapped
  /// `ReorderableListView`, and dragging a task between columns of one section
  /// is not a thing, so the sections themselves are what go side by side. At
  /// one column this is exactly the list the page has always built. Above it,
  /// the sections fill the independently scrolling columns in reading order
  /// through `columnMajorFill` — Daily and Routine in the first column, Work in
  /// the second — and the score card follows the last section, as it does when
  /// stacked. Round-robin dealing, used before v1.4.3, put Routine beside Daily
  /// and Work underneath it, separating the two one-time lists a user reads
  /// together; column-major fill keeps a long Daily list from pushing Work off
  /// the bottom just as well.
  Widget _buildTaskArea(ThemeData theme, AppLocalizations l10n, int columns) {
    final sections = _taskSections(theme, l10n);
    final scoreCard = _buildDailyScoreCard(theme, l10n);
    // On-device AI insight about today (v1.5.0); renders nothing while AI is
    // off, on Windows, or when another day is selected.
    final aiCard = _isToday ? _buildAiCard() : null;
    if (columns <= 1) {
      return ListView(
        children: [
          for (var i = 0; i < sections.length; i++) ...[
            if (i > 0) const Divider(indent: 16, endIndent: 16),
            sections[i],
          ],
          scoreCard,
          ?aiCard,
          const SizedBox(height: 80),
        ],
      );
    }
    final fill = columnMajorFill(sections.length, columns);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var column = 0; column < columns; column++) ...[
          if (column > 0) const VerticalDivider(width: 1),
          Expanded(
            child: ListView(
              children: [
                for (var j = 0; j < fill[column].length; j++) ...[
                  if (j > 0) const Divider(indent: 16, endIndent: 16),
                  sections[fill[column][j]],
                ],
                if (column == columns - 1) ...[scoreCard, ?aiCard],
                const SizedBox(height: 80),
              ],
            ),
          ),
        ],
      ],
    );
  }

  /// Purpose: Return the three task sections in their fixed display order.
  /// Inputs: `theme`, `l10n`.
  /// Returns: `List<Widget>` — Daily, Routine, Work.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. Extracted so the single
  /// and multi-column layouts are two arrangements of one list rather than two
  /// copies of the same three sections. The score card is not one of them: it
  /// is placed by `_buildTaskArea`, after whichever section comes last.
  List<Widget> _taskSections(ThemeData theme, AppLocalizations l10n) {
    return [
      TaskSectionWidget(
        title: l10n.todoSectionDaily,
        icon: Icons.repeat,
        color: theme.colorScheme.primary,
        tasks: _dailyForDate,
        taskType: TaskType.daily,
        sortMode: _taskSortMode(TaskType.daily),
        onSortModeChanged: (mode) =>
            _onTaskSortModeChanged(TaskType.daily, mode),
        onReorder: (tasks, oldIndex, newIndex) =>
            _onTaskReorder(TaskType.daily, tasks, oldIndex, newIndex),
        onToggle: _toggleTask,
        onDelete: _deleteTask,
        onEdit: _editTask,
        onSubtaskToggle: _toggleSubtask,
      ),
      TaskSectionWidget(
        title: l10n.todoSectionRoutine,
        icon: Icons.today,
        color: theme.colorScheme.tertiary,
        tasks: _routineForDate,
        taskType: TaskType.routineOnce,
        sortMode: _taskSortMode(TaskType.routineOnce),
        onSortModeChanged: (mode) =>
            _onTaskSortModeChanged(TaskType.routineOnce, mode),
        onReorder: (tasks, oldIndex, newIndex) =>
            _onTaskReorder(TaskType.routineOnce, tasks, oldIndex, newIndex),
        onToggle: _toggleTask,
        onDelete: _deleteTask,
        onEdit: _editTask,
        onSubtaskToggle: _toggleSubtask,
      ),
      TaskSectionWidget(
        title: l10n.todoSectionWork,
        icon: Icons.work_outline,
        color: theme.colorScheme.secondary,
        tasks: _workForDate,
        taskType: TaskType.workOnce,
        sortMode: _taskSortMode(TaskType.workOnce),
        onSortModeChanged: (mode) =>
            _onTaskSortModeChanged(TaskType.workOnce, mode),
        onReorder: (tasks, oldIndex, newIndex) =>
            _onTaskReorder(TaskType.workOnce, tasks, oldIndex, newIndex),
        onToggle: _toggleTask,
        onDelete: _deleteTask,
        onEdit: _editTask,
        onSubtaskToggle: _toggleSubtask,
      ),
    ];
  }
}

class _TodoDataError extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  /// Purpose: Show a blocking todo data read error.
  /// Inputs: `message`, `onRetry`.
  /// Returns: A new `_TodoDataError` instance.
  /// Side effects: None.
  /// Notes: Keeps write actions unavailable while the todo JSON is unreadable.
  const _TodoDataError({required this.message, required this.onRetry});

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
              l10n.todoDataUnreadableTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.todoDataUnreadableMessage,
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
              label: Text(l10n.todoDataRetry),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Calendar Page ---

class _TodoCalendarPage extends StatefulWidget {
  final DateTime selectedDate;
  final int weekStartDay;
  final DailyScoreLog dailyScores;
  final bool Function(DateTime) allDailyCompleted;
  final bool Function(DateTime) allTasksCompleted;
  final bool Function(DateTime) someDailyCompleted;
  final bool Function(DateTime) hasFutureScheduledOneTimeTask;

  /// Purpose: Create the secondary Todo calendar page.
  /// Inputs: `selectedDate`, `weekStartDay`, scores, completion callbacks, scheduled-task callback.
  /// Returns: A new `_TodoCalendarPage` instance.
  /// Side effects: None.
  /// Notes: Tapping a date returns it to the parent Todo page.
  const _TodoCalendarPage({
    required this.selectedDate,
    required this.weekStartDay,
    required this.dailyScores,
    required this.allDailyCompleted,
    required this.allTasksCompleted,
    required this.someDailyCompleted,
    required this.hasFutureScheduledOneTimeTask,
  });

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<_TodoCalendarPage> createState() => _TodoCalendarPageState();
}

class _TodoCalendarPageState extends State<_TodoCalendarPage> {
  late DateTime _viewMonth;

  /// Purpose: Initialize the page to the selected date's month.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Initializes local state.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    _viewMonth = DateTime(widget.selectedDate.year, widget.selectedDate.month);
  }

  /// Purpose: Move the visible calendar to the previous month.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Updates local UI state.
  /// Notes: None.
  void _prevMonth() {
    setState(() {
      _viewMonth = DateTime(_viewMonth.year, _viewMonth.month - 1);
    });
  }

  /// Purpose: Move the visible calendar to the next month.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Updates local UI state.
  /// Notes: None.
  void _nextMonth() {
    setState(() {
      _viewMonth = DateTime(_viewMonth.year, _viewMonth.month + 1);
    });
  }

  /// Purpose: Move the visible calendar by whole years.
  /// Inputs: `delta`.
  /// Returns: None.
  /// Side effects: Updates local UI state.
  /// Notes: Preserves the current visible month.
  void _changeYear(int delta) {
    setState(() {
      _viewMonth = DateTime(_viewMonth.year + delta, _viewMonth.month);
    });
  }

  /// Purpose: Jump the visible calendar to a specific month in the same year.
  /// Inputs: `month`.
  /// Returns: None.
  /// Side effects: Updates local UI state.
  /// Notes: Month uses Dart's 1-12 month numbering.
  void _jumpToMonth(int month) {
    setState(() {
      _viewMonth = DateTime(_viewMonth.year, month);
    });
  }

  /// Purpose: Return every day and score shown in the current month.
  /// Inputs: None.
  /// Returns: `List<MapEntry<DateTime, int>>`.
  /// Side effects: None.
  /// Notes: Missing score entries are included as zero.
  List<MapEntry<DateTime, int>> get _monthScoreEntries {
    final daysInMonth = DateTime(_viewMonth.year, _viewMonth.month + 1, 0).day;
    return [
      for (var day = 1; day <= daysInMonth; day++)
        MapEntry(
          DateTime(_viewMonth.year, _viewMonth.month, day),
          widget.dailyScores.scoreFor(
            DateTime(_viewMonth.year, _viewMonth.month, day),
          ),
        ),
    ];
  }

  /// Purpose: Return whether two date values represent the same day.
  /// Inputs: `a`, `b`.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Time components are ignored.
  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Purpose: Return from the calendar page with a picked date.
  /// Inputs: `date`.
  /// Returns: None.
  /// Side effects: Pops this route with the selected date.
  /// Notes: The parent Todo page applies the actual selection state.
  void _pickDate(DateTime date) {
    Navigator.pop(context, date);
  }

  /// Purpose: Build the year and month jump controls.
  /// Inputs: `theme`, `l10n`.
  /// Returns: A widget for changing the visible month.
  /// Side effects: Creates UI widgets and wires jump callbacks.
  /// Notes: The controls stay inline so the calendar page does not open another picker dialog.
  Widget _buildMonthNavigator(ThemeData theme, AppLocalizations l10n) {
    final monthFormat = DateFormat.MMM(l10n.localeName);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.keyboard_double_arrow_left),
                  onPressed: () => _changeYear(-1),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      DateFormat('yyyy', l10n.localeName).format(_viewMonth),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.keyboard_double_arrow_right),
                  onPressed: () => _changeYear(1),
                ),
              ],
            ),
            const SizedBox(height: 4),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var month = 1; month <= 12; month++)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: ChoiceChip(
                        label: Text(
                          monthFormat.format(DateTime(_viewMonth.year, month)),
                        ),
                        selected: _viewMonth.month == month,
                        onSelected: (_) => _jumpToMonth(month),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build the month calendar grid and legend.
  /// Inputs: `theme`, `l10n`.
  /// Returns: A widget showing the visible month.
  /// Side effects: Creates UI widgets and wires date callbacks.
  /// Notes: Day cells keep the same task-completion and scheduled-task markers as the Todo home calendar.
  Widget _buildCalendarCard(ThemeData theme, AppLocalizations l10n) {
    final today = DateTime.now();
    final firstDayOfMonth = DateTime(_viewMonth.year, _viewMonth.month, 1);
    final daysInMonth = DateTime(_viewMonth.year, _viewMonth.month + 1, 0).day;
    final leadingBlanks = leadingBlankDaysForMonth(
      firstDayOfMonth,
      weekStartDay: widget.weekStartDay,
    );
    final totalCells = ((leadingBlanks + daysInMonth + 6) ~/ 7) * 7;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: _prevMonth,
                ),
                Text(
                  DateFormat('MMMM yyyy', l10n.localeName).format(_viewMonth),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: _nextMonth,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                for (final weekday in weekdaySequence(widget.weekStartDay))
                  Expanded(
                    child: Center(
                      child: Text(
                        localizedWeekdayLabel(weekday, l10n.localeName),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
              ),
              itemCount: totalCells,
              itemBuilder: (context, index) {
                final dayOffset = index - leadingBlanks;
                if (dayOffset < 0 || dayOffset >= daysInMonth) {
                  return const SizedBox.shrink();
                }
                final day = dayOffset + 1;
                final date = DateTime(_viewMonth.year, _viewMonth.month, day);
                return _buildCalendarDayCell(date, today, theme);
              },
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 4,
              children: [
                _CalendarLegendItem(
                  icon: Icons.circle,
                  iconSize: 6,
                  color: theme.colorScheme.outline,
                  label: l10n.todoCalendarSomeDaily,
                ),
                _CalendarLegendItem(
                  icon: Icons.circle,
                  iconSize: 6,
                  color: theme.colorScheme.tertiary,
                  label: l10n.todoCalendarAllDaily,
                ),
                _CalendarLegendItem(
                  icon: Icons.check_circle,
                  iconSize: 8,
                  color: theme.colorScheme.primary,
                  label: l10n.todoCalendarAllDone,
                ),
                _CalendarLegendItem(
                  icon: Icons.event_note,
                  iconSize: 8,
                  color: theme.colorScheme.secondary,
                  label: l10n.todoCalendarScheduledTodo,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build one date cell inside the month calendar.
  /// Inputs: `date`, `today`, `theme`.
  /// Returns: A tappable widget for one calendar date.
  /// Side effects: Creates UI widgets and may pop this route when tapped.
  /// Notes: Completion marker priority matches the original calendar dialog.
  Widget _buildCalendarDayCell(DateTime date, DateTime today, ThemeData theme) {
    final isSelected = _isSameDay(date, widget.selectedDate);
    final isToday = _isSameDay(date, today);
    final allDone = widget.allTasksCompleted(date);
    final dailyDone = widget.allDailyCompleted(date);
    final someDone = widget.someDailyCompleted(date);
    final hasScheduledTodo = widget.hasFutureScheduledOneTimeTask(date);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () => _pickDate(date),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: allDone
              ? theme.colorScheme.primary.withValues(alpha: 0.2)
              : isSelected
              ? theme.colorScheme.primaryContainer
              : null,
          border: isToday
              ? Border.all(color: theme.colorScheme.primary, width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${date.day}',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: isSelected || isToday ? FontWeight.bold : null,
                color: allDone ? theme.colorScheme.primary : null,
              ),
            ),
            if (allDone || dailyDone || someDone || hasScheduledTodo)
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (allDone)
                    Icon(
                      Icons.check_circle,
                      size: 8,
                      color: theme.colorScheme.primary,
                    )
                  else if (dailyDone)
                    Icon(
                      Icons.circle,
                      size: 6,
                      color: theme.colorScheme.tertiary,
                    )
                  else if (someDone)
                    Icon(
                      Icons.circle,
                      size: 6,
                      color: theme.colorScheme.outline,
                    ),
                  if ((allDone || dailyDone || someDone) && hasScheduledTodo)
                    const SizedBox(width: 2),
                  if (hasScheduledTodo)
                    Icon(
                      Icons.event_note,
                      size: 8,
                      color: theme.colorScheme.secondary,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build the daily score trend chart for the visible month.
  /// Inputs: `theme`, `l10n`.
  /// Returns: A widget containing a monthly score line chart.
  /// Side effects: Creates chart UI widgets.
  /// Notes: Every day is plotted, so zero scores and missing days remain visible.
  Widget _buildScoreTrendCard(ThemeData theme, AppLocalizations l10n) {
    final entries = _monthScoreEntries;
    final spots = entries
        .map(
          (entry) => FlSpot(entry.key.day.toDouble(), entry.value.toDouble()),
        )
        .toList();
    final dateFormat = DateFormat.MMMd(l10n.localeName);
    final scoreColor = theme.colorScheme.primary;

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.todoScoreTrend,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  minX: 1,
                  maxX: entries.length.toDouble(),
                  minY: DailyScoreLog.minScore.toDouble(),
                  maxY: DailyScoreLog.maxScore.toDouble(),
                  gridData: FlGridData(
                    show: true,
                    horizontalInterval: 1,
                    verticalInterval: 7,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: value == 0
                          ? theme.colorScheme.outline.withValues(alpha: 0.65)
                          : theme.colorScheme.outlineVariant.withValues(
                              alpha: 0.3,
                            ),
                      strokeWidth: value == 0 ? 1.1 : 0.5,
                    ),
                    getDrawingVerticalLine: (value) => FlLine(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.22,
                      ),
                      strokeWidth: 0.5,
                      dashArray: [4, 4],
                    ),
                  ),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        interval: 7,
                        minIncluded: true,
                        maxIncluded: true,
                        getTitlesWidget: (value, meta) {
                          final day = value.round();
                          if ((value - day).abs() > 0.01 ||
                              day < 1 ||
                              day > entries.length) {
                            return const SizedBox.shrink();
                          }
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              '$day',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 32,
                        interval: 5,
                        getTitlesWidget: (value, meta) {
                          if (value % 5 != 0) return const SizedBox.shrink();
                          return SideTitleWidget(
                            meta: meta,
                            child: Text(
                              value.toInt().toString(),
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.35,
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: false,
                      color: scoreColor,
                      barWidth: 2.5,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          final color = spot.y == 0
                              ? theme.colorScheme.onSurfaceVariant
                              : spot.y > 0
                              ? theme.colorScheme.primary
                              : theme.colorScheme.error;
                          return FlDotCirclePainter(
                            radius: 2.6,
                            color: color,
                            strokeColor: theme.colorScheme.surface,
                            strokeWidth: 1,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: scoreColor.withValues(alpha: 0.08),
                      ),
                    ),
                  ],
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => theme.colorScheme.inverseSurface,
                      getTooltipItems: (spots) => spots.map((spot) {
                        var dayIndex = spot.x.round() - 1;
                        if (dayIndex < 0) dayIndex = 0;
                        if (dayIndex >= entries.length) {
                          dayIndex = entries.length - 1;
                        }
                        final entry = entries[dayIndex];
                        return LineTooltipItem(
                          '${dateFormat.format(entry.key)}\n${l10n.todoDailyScore}: ${entry.value}',
                          TextStyle(
                            color: theme.colorScheme.onInverseSurface,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build the joyful and suffering day lists for the visible month.
  /// Inputs: `theme`, `l10n`.
  /// Returns: A widget containing two date lists.
  /// Side effects: Creates UI widgets and wires date callbacks.
  /// Notes: Joyful days are score >= 4; suffering days are score <= -4.
  Widget _buildScoreListsCard(ThemeData theme, AppLocalizations l10n) {
    final joyfulDays = _monthScoreEntries
        .where((entry) => entry.value >= 4)
        .toList();
    final sufferingDays = _monthScoreEntries
        .where((entry) => entry.value <= -4)
        .toList();

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildScoreDaySection(
              theme: theme,
              l10n: l10n,
              title: l10n.todoJoyfulDays,
              emptyText: l10n.todoNoJoyfulDays,
              icon: Icons.wb_sunny_outlined,
              color: theme.colorScheme.primary,
              entries: joyfulDays,
            ),
            const Divider(height: 24),
            _buildScoreDaySection(
              theme: theme,
              l10n: l10n,
              title: l10n.todoSufferingDays,
              emptyText: l10n.todoNoSufferingDays,
              icon: Icons.thunderstorm_outlined,
              color: theme.colorScheme.error,
              entries: sufferingDays,
            ),
          ],
        ),
      ),
    );
  }

  /// Purpose: Build one extreme-score date list section.
  /// Inputs: `theme`, `l10n`, section labels, `icon`, `color`, `entries`.
  /// Returns: A widget for one score-day list.
  /// Side effects: Creates UI widgets and wires date callbacks.
  /// Notes: Date chips use the same date-pick behavior as calendar day cells.
  Widget _buildScoreDaySection({
    required ThemeData theme,
    required AppLocalizations l10n,
    required String title,
    required String emptyText,
    required IconData icon,
    required Color color,
    required List<MapEntry<DateTime, int>> entries,
  }) {
    final dateFormat = DateFormat.MMMd(l10n.localeName);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (entries.isEmpty)
          Text(
            emptyText,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final entry in entries)
                ActionChip(
                  avatar: CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.14),
                    foregroundColor: color,
                    child: Text(
                      entry.value > 0 ? '+${entry.value}' : '${entry.value}',
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                  label: Text(dateFormat.format(entry.key)),
                  onPressed: () => _pickDate(entry.key),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
      ],
    );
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

    // Pushed on top of the shell, so its own width is the whole width — there
    // is no navigation rail to subtract. The double gate: the window must have
    // the shape, and the page must have room for both blocks.
    final screen = MediaQuery.sizeOf(context);
    final sideBySide =
        canSplitLayout(screen.width, screen.height) &&
        useTodoCalendarSideBySide(screen.width);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.todoCalendar), centerTitle: true),
      body: SafeArea(
        child: ListView(
          children: [
            _buildMonthNavigator(theme, l10n),
            if (sideBySide)
              // A month grid and a trend chart stacked are two full screens on
              // a phone; side by side they are one on a tablet. Deliberately
              // not wrapped in IntrinsicHeight: the trend chart scrolls
              // horizontally, so asking it for an intrinsic width makes it
              // report the whole series and overflow the row.
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: todoCalendarPaneWidth(screen.width),
                    child: _buildCalendarCard(theme, l10n),
                  ),
                  Expanded(child: _buildScoreTrendCard(theme, l10n)),
                ],
              )
            else ...[
              _buildCalendarCard(theme, l10n),
              _buildScoreTrendCard(theme, l10n),
            ],
            _buildScoreListsCard(theme, l10n),
          ],
        ),
      ),
    );
  }
}

class _CalendarLegendItem extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final Color color;
  final String label;

  /// Purpose: Create a compact calendar legend item.
  /// Inputs: `icon`, `iconSize`, `color`, `label`.
  /// Returns: A new `_CalendarLegendItem` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  const _CalendarLegendItem({
    required this.icon,
    required this.iconSize,
    required this.color,
    required this.label,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: iconSize, color: color),
        const SizedBox(width: 4),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
