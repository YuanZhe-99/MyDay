import 'package:flutter/foundation.dart' show listEquals;
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../../shared/widgets/adaptive_tile_grid.dart';
import '../../../shared/widgets/app_date_picker.dart';
import '../../../shared/widgets/unsaved_changes_guard.dart';
import '../constants/task_emojis.dart';
import '../models/task.dart';
import '../utils/emoji_suggester.dart';
import 'emoji_suggestion_row.dart';
import 'recurrence_picker.dart';

class AddTaskDialog extends StatefulWidget {
  final DateTime? defaultDate;

  /// When set, pre-fills all fields and uses this as the dialog title.
  final Task? initialTask;
  final String? dialogTitle;

  /// Purpose: Create a add task dialog instance.
  /// Inputs: None.
  /// Returns: A new `AddTaskDialog` instance.
  /// Side effects: None.
  /// Notes: None.
  const AddTaskDialog({
    super.key,
    this.defaultDate,
    this.initialTask,
    this.dialogTitle,
  });

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  final _subtaskController = TextEditingController();
  TaskType _selectedType = TaskType.routineOnce;
  TimeOfDay? _reminderTime;
  String? _selectedEmoji;
  DateTime? _scheduledDate;
  DateTime? _dueDate;
  TaskRecurrence? _recurrence;
  final List<String> _subtaskTitles = [];
  late final String _initialSignature;

  /// Emojis suggested for the current title, best first.
  List<String> _suggestedEmojis = const [];

  /// True once the user chose or removed an emoji themselves, or the prefilled task already had
  /// one; stops title-driven auto-fill for the rest of this dialog session.
  bool _emojiPickedManually = false;

  /// Title text last seen by `_onTitleChanged`, so selection-only notifications are ignored.
  String _lastTitleText = '';

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    _scheduledDate = widget.initialTask?.scheduledDate ?? widget.defaultDate;
    if (widget.initialTask != null) {
      final t = widget.initialTask!;
      _titleController.text = t.title;
      _noteController.text = t.note ?? '';
      _selectedType = t.type;
      _selectedEmoji = t.emoji;
      _dueDate = t.dueDate;
      _recurrence = t.recurrence;
      if (t.reminderTime != null) {
        _reminderTime = TimeOfDay.fromDateTime(t.reminderTime!);
      }
      for (final s in t.subtasks) {
        _subtaskTitles.add(s.title);
      }
    }
    _emojiPickedManually = _selectedEmoji != null;
    _lastTitleText = _titleController.text;
    _suggestedEmojis = suggestEmojis(_titleController.text);
    _titleController.addListener(_onTitleChanged);
    _initialSignature = _signature();
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    _titleController.removeListener(_onTitleChanged);
    _titleController.dispose();
    _noteController.dispose();
    _subtaskController.dispose();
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
                widget.dialogTitle ?? l10n.todoAddTask,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Title + Emoji
              Row(
                children: [
                  GestureDetector(
                    onTap: () => _showEmojiPicker(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.colorScheme.outline),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: _selectedEmoji != null
                            ? Text(
                                _selectedEmoji!,
                                style: const TextStyle(fontSize: 22),
                              )
                            : Icon(
                                Icons.add_reaction_outlined,
                                color: theme.colorScheme.outline,
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _titleController,
                      autofocus: true,
                      decoration: InputDecoration(
                        labelText: l10n.todoTitle,
                        hintText: l10n.todoWhatNeedsDone,
                      ),
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(guard),
                    ),
                  ),
                ],
              ),
              if (_suggestedEmojis.isNotEmpty) ...[
                const SizedBox(height: 8),
                EmojiSuggestionRow(
                  suggestions: _suggestedEmojis,
                  selected: _selectedEmoji,
                  onSelected: _pickEmoji,
                ),
              ],
              const SizedBox(height: 16),

              TextField(
                controller: _noteController,
                decoration: InputDecoration(
                  labelText: l10n.todoNote,
                  hintText: l10n.todoNoteHint,
                ),
                minLines: 1,
                maxLines: 3,
                textInputAction: TextInputAction.newline,
              ),
              const SizedBox(height: 16),

              // Type selector
              SegmentedButton<TaskType>(
                segments: [
                  ButtonSegment(
                    value: TaskType.daily,
                    label: Text(l10n.todoDailyTask),
                    icon: const Icon(Icons.repeat, size: 16),
                  ),
                  ButtonSegment(
                    value: TaskType.routineOnce,
                    label: Text(l10n.todoRoutineTask),
                    icon: const Icon(Icons.today, size: 16),
                  ),
                  ButtonSegment(
                    value: TaskType.workOnce,
                    label: Text(l10n.todoWorkTask),
                    icon: const Icon(Icons.work_outline, size: 16),
                  ),
                ],
                selected: {_selectedType},
                onSelectionChanged: (set) {
                  setState(() => _selectedType = set.first);
                },
              ),
              const SizedBox(height: 12),

              // Reminder time (optional)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  _reminderTime != null
                      ? Icons.notifications_active
                      : Icons.notifications_none,
                  color: _reminderTime != null
                      ? theme.colorScheme.primary
                      : null,
                ),
                title: Text(
                  _reminderTime != null
                      ? l10n.todoReminderAt(_reminderTime!.format(context))
                      : l10n.todoAddReminder,
                ),
                trailing: _reminderTime != null
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () => setState(() => _reminderTime = null),
                      )
                    : null,
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: _reminderTime ?? TimeOfDay.now(),
                  );
                  if (time != null) {
                    setState(() => _reminderTime = time);
                  }
                },
              ),
              const SizedBox(height: 12),

              // Scheduled date (for one-time tasks)
              if (_selectedType != TaskType.daily)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.event),
                  title: Text(
                    _scheduledDate != null
                        ? l10n.todoScheduledAt(_fmtDate(_scheduledDate!))
                        : l10n.todoSetScheduledDate,
                  ),
                  onTap: () async {
                    final picked = await showAppDatePicker(
                      context: context,
                      initialDate: _scheduledDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      title: l10n.todoSetScheduledDate,
                    );
                    if (picked != null) setState(() => _scheduledDate = picked);
                  },
                ),

              // Due date (optional, for one-time tasks)
              if (_selectedType != TaskType.daily)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    _dueDate != null ? Icons.flag : Icons.flag_outlined,
                    color: _dueDate != null ? theme.colorScheme.error : null,
                  ),
                  title: Text(
                    _dueDate != null
                        ? '${l10n.todoDueDate}: ${_fmtDate(_dueDate!)}'
                        : l10n.todoSetDueDate,
                  ),
                  trailing: _dueDate != null
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () => setState(() => _dueDate = null),
                        )
                      : null,
                  onTap: () async {
                    final picked = await showAppDatePicker(
                      context: context,
                      initialDate: _dueDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime.now().add(const Duration(days: 3650)),
                      title: l10n.todoSetDueDate,
                    );
                    if (picked != null) setState(() => _dueDate = picked);
                  },
                ),

              // Recurrence (for one-time tasks)
              if (_selectedType != TaskType.daily)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.repeat,
                    color: _recurrence != null
                        ? theme.colorScheme.primary
                        : null,
                  ),
                  title: Text(
                    _recurrence != null
                        ? _recurrenceLabel(_recurrence!, l10n)
                        : l10n.todoRecurrence,
                  ),
                  trailing: _recurrence != null
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () => setState(() => _recurrence = null),
                        )
                      : null,
                  onTap: () => _showRecurrencePicker(l10n),
                ),

              // Subtasks
              if (_subtaskTitles.isNotEmpty) ...[
                Text(l10n.todoSubtasks, style: theme.textTheme.bodySmall),
                const SizedBox(height: 4),
                ..._subtaskTitles.asMap().entries.map(
                  (entry) => Row(
                    children: [
                      const Icon(Icons.check_box_outline_blank, size: 18),
                      const SizedBox(width: 8),
                      Expanded(child: Text(entry.value)),
                      IconButton(
                        icon: const Icon(Icons.close, size: 16),
                        onPressed: () {
                          setState(() => _subtaskTitles.removeAt(entry.key));
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
              ],
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _subtaskController,
                      decoration: InputDecoration(
                        hintText: l10n.todoAddSubtask,
                        isDense: true,
                        border: InputBorder.none,
                      ),
                      style: theme.textTheme.bodyMedium,
                      onSubmitted: (_) => _addSubtask(),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline, size: 20),
                    onPressed: _addSubtask,
                  ),
                ],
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
                    child: Text(l10n.commonAdd),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Purpose: Provide the internal add subtask helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _addSubtask() {
    final text = _subtaskController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _subtaskTitles.add(text);
      _subtaskController.clear();
    });
  }

  /// Purpose: Recompute emoji suggestions when the title changes and auto-fill the icon.
  /// Inputs: None (reads `_titleController.text`).
  /// Returns: None.
  /// Side effects: Calls `setState`; replaces `_selectedEmoji` while `_emojiPickedManually` is false.
  /// Notes: Auto-fill follows the best suggestion and clears the icon when no suggestion is left,
  /// so a stale auto-filled emoji never outlives the text that produced it. The controller also
  /// notifies on selection changes (including the cursor placed when the autofocused field gains
  /// focus), so only a real text change is acted on — opening an untouched task never auto-fills
  /// or dirties the form.
  void _onTitleChanged() {
    final text = _titleController.text;
    if (text == _lastTitleText) return;
    _lastTitleText = text;
    final next = suggestEmojis(_titleController.text);
    final emoji = _emojiPickedManually ? _selectedEmoji : next.firstOrNull;
    if (listEquals(next, _suggestedEmojis) && emoji == _selectedEmoji) return;
    setState(() {
      _suggestedEmojis = next;
      _selectedEmoji = emoji;
    });
  }

  /// Purpose: Apply an emoji the user chose themselves (grid, chip, custom input, or removal).
  /// Inputs: `emoji` (null removes the icon).
  /// Returns: None.
  /// Side effects: Calls `setState`; sets `_selectedEmoji` and stops auto-fill for this dialog.
  /// Notes: Every manual path goes through here so auto-fill can never overwrite a user choice.
  void _pickEmoji(String? emoji) {
    setState(() {
      _selectedEmoji = emoji;
      _emojiPickedManually = true;
    });
  }

  /// Purpose: Provide the internal show emoji picker helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _showEmojiPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.commonPickIcon,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              // Flexible lets the grid scroll inside the sheet once the list
              // outgrows it (the candidate list is far taller than 9/16 of a
              // phone screen).
              Flexible(
                child: LayoutBuilder(
                  builder: (context, constraints) => GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      // Cells are square tap targets holding a single glyph, so
                      // the tap target is the minimum. A fixed count made them
                      // smaller than 44 dp on a narrow phone and wasted the room
                      // a wide dialog gives them.
                      crossAxisCount: columnCapacity(
                        constraints.maxWidth,
                        minItemWidth: pickerCellMinWidth,
                        gap: 4,
                        maxColumns: pickerMaxColumns,
                      ),
                      mainAxisSpacing: 4,
                      crossAxisSpacing: 4,
                    ),
                    itemCount: commonTaskEmojis.length + 1,
                    itemBuilder: (context, index) {
                      if (index < commonTaskEmojis.length) {
                        final emoji = commonTaskEmojis[index];
                        return InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () {
                            _pickEmoji(emoji);
                            Navigator.pop(context);
                          },
                          child: Center(
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 24),
                            ),
                          ),
                        );
                      }
                      return InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          Navigator.pop(context);
                          _showCustomEmojiInput(context);
                        },
                        child: Center(
                          child: Icon(
                            Icons.edit_outlined,
                            size: 24,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: () {
                    _pickEmoji(null);
                    Navigator.pop(context);
                  },
                  child: Text(AppLocalizations.of(context)!.commonRemoveIcon),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Purpose: Provide the internal show custom emoji input helper for this file.
  /// Inputs: `outerContext`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _showCustomEmojiInput(BuildContext outerContext) {
    final controller = TextEditingController();
    showDialog(
      context: outerContext,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(outerContext)!.todoCustomEmoji),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: AppLocalizations.of(outerContext)!.todoCustomEmojiHint,
          ),
          onSubmitted: (value) {
            final text = value.trim();
            if (text.isNotEmpty) {
              _pickEmoji(text.characters.first);
            }
            Navigator.pop(ctx);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.of(outerContext)!.commonCancel),
          ),
          FilledButton(
            onPressed: () {
              final text = controller.text.trim();
              if (text.isNotEmpty) {
                _pickEmoji(text.characters.first);
              }
              Navigator.pop(ctx);
            },
            child: Text(AppLocalizations.of(outerContext)!.commonSave),
          ),
        ],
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
    _titleController.text.trim(),
    _noteController.text.trim(),
    _subtaskController.text.trim(),
    _selectedType.name,
    _reminderTime,
    _selectedEmoji,
    _scheduledDate,
    _dueDate,
    _recurrenceSignature(_recurrence),
    _subtaskTitles,
  ]);

  /// Purpose: Provide the internal recurrence signature helper for this file.
  /// Inputs: `recurrence`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _recurrenceSignature(TaskRecurrence? recurrence) {
    if (recurrence == null) return '';
    return formSignature([
      recurrence.type.name,
      recurrence.intervalDays,
      recurrence.dayOfMonth,
      recurrence.monthOfYear,
    ]);
  }

  /// Purpose: Provide the internal submit helper for this file.
  /// Inputs: `guard`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _submit(UnsavedChangesController guard) {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;
    final note = _noteController.text.trim();
    final pendingSubtask = _subtaskController.text.trim();
    final subtaskTitles = [
      ..._subtaskTitles,
      if (pendingSubtask.isNotEmpty) pendingSubtask,
    ];

    DateTime? reminder;
    if (_reminderTime != null) {
      final now = DateTime.now();
      reminder = DateTime(
        now.year,
        now.month,
        now.day,
        _reminderTime!.hour,
        _reminderTime!.minute,
      );
    }

    final task = Task(
      title: title,
      note: note.isEmpty ? null : note,
      emoji: _selectedEmoji,
      type: _selectedType,
      reminderTime: reminder,
      subtasks: subtaskTitles.map((t) => SubTask(title: t)).toList(),
      scheduledDate: _selectedType != TaskType.daily
          ? _scheduledDate ?? widget.defaultDate ?? DateTime.now()
          : null,
      startDate: _selectedType == TaskType.daily
          ? widget.defaultDate ?? DateTime.now()
          : null,
      dueDate: _selectedType != TaskType.daily ? _dueDate : null,
      recurrence: _selectedType != TaskType.daily ? _recurrence : null,
    );
    guard.pop(task);
  }

  /// Purpose: Provide the internal fmt date helper for this file.
  /// Inputs: `d`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _fmtDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Purpose: Provide the internal recurrence label helper for this file.
  /// Inputs: `r`, `l10n`.
  /// Returns: `String`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  String _recurrenceLabel(TaskRecurrence r, AppLocalizations l10n) {
    switch (r.type) {
      case RecurrenceType.everyNDays:
        return l10n.todoRecurrenceEveryNDays(r.intervalDays);
      case RecurrenceType.monthlyOnDay:
        return l10n.todoRecurrenceMonthlyOnDay(r.dayOfMonth);
      case RecurrenceType.yearlyOnMonthDay:
        return l10n.todoRecurrenceYearlyOnDate(r.monthOfYear, r.dayOfMonth);
    }
  }

  /// Purpose: Provide the internal show recurrence picker helper for this file.
  /// Inputs: `l10n`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _showRecurrencePicker(AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (ctx) => RecurrencePicker(
        initial: _recurrence,
        onSelected: (r) {
          setState(() => _recurrence = r);
          Navigator.pop(ctx);
        },
      ),
    );
  }
}
