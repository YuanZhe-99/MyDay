import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/adaptive_tile_grid.dart';
import '../../../shared/services/image_service.dart';
import '../../../shared/widgets/stored_image.dart';
import '../../../shared/widgets/app_date_picker.dart';
import '../../../shared/widgets/unsaved_changes_guard.dart';
import '../models/finance.dart';
import '../services/balance_util.dart';

class AddSubscriptionDialog extends StatefulWidget {
  final List<Category> categories;
  final List<Account> accounts;
  final Subscription? subscription;
  final bool restoreAsCopy;

  /// Purpose: Create a add subscription dialog instance.
  /// Inputs: `categories`, `accounts`, optional `subscription`, and restore-copy mode.
  /// Returns: A new `AddSubscriptionDialog` instance.
  /// Side effects: None.
  /// Notes: `restoreAsCopy` uses the subscription as defaults but returns a new active subscription.
  const AddSubscriptionDialog({
    super.key,
    this.categories = const [],
    this.accounts = const [],
    this.subscription,
    this.restoreAsCopy = false,
  });

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  State<AddSubscriptionDialog> createState() => _AddSubscriptionDialogState();
}

class _AddSubscriptionDialogState extends State<AddSubscriptionDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;
  late final TextEditingController _trialDaysController;
  late DateTime _startDate;
  late BillingCycleType _cycleType;
  late int _billingInterval;
  late String _currency;
  String? _selectedEmoji;
  String? _imagePath;
  Category? _selectedCategory;
  Account? _selectedAccount;
  late final String _initialSignature;

  static const _commonEmojis = [
    '🎵',
    '🎬',
    '📺',
    '🎮',
    '☁️',
    '📱',
    '💻',
    '🏋️',
    '📚',
    '🎧',
    '🔒',
    '📦',
    '🚗',
    '🏠',
    '💊',
    '🍔',
  ];

  static const _presets = [
    ('Spotify', '🎵'),
    ('Netflix', '🎬'),
    ('YouTube Premium', '▶️'),
    ('Apple Music', '🍎'),
    ('Apple iCloud+', '☁️'),
    ('Disney+', '🏰'),
    ('Amazon Prime', '📦'),
    ('ChatGPT Plus', '🤖'),
    ('Claude Pro', '🧠'),
    ('GitHub Copilot', '💻'),
    ('Google One', '☁️'),
    ('Microsoft 365', '📝'),
    ('Adobe CC', '🎨'),
    ('Notion', '📓'),
    ('Dropbox', '📁'),
    ('Nintendo Online', '🎮'),
    ('PlayStation Plus', '🎮'),
    ('Xbox Game Pass', '🎮'),
    ('Bilibili', '📺'),
    ('iQIYI', '📺'),
  ];

  /// Purpose: Return whether this dialog edits the existing subscription in place.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool get _isEditing => widget.subscription != null && !_isRestoringCopy;

  /// Purpose: Return whether this dialog creates a new subscription from an old one.
  /// Inputs: None.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  bool get _isRestoringCopy =>
      widget.restoreAsCopy && widget.subscription != null;

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Guard any post-await UI updates with `mounted` when needed.
  @override
  void initState() {
    super.initState();
    final sub = widget.subscription;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _nameController = TextEditingController(text: sub?.name ?? '');
    _amountController = TextEditingController(
      text: sub != null ? sub.amount.toStringAsFixed(2) : '',
    );
    _noteController = TextEditingController(text: sub?.note ?? '');
    _trialDaysController = TextEditingController(
      text: sub != null && sub.trialDays > 0 ? sub.trialDays.toString() : '',
    );
    _startDate = _isRestoringCopy ? today : (sub?.startDate ?? DateTime.now());
    _cycleType = sub?.billingCycleType ?? BillingCycleType.monthly;
    _billingInterval = sub?.billingInterval ?? 1;
    _selectedEmoji = sub?.emoji;
    _imagePath = sub?.imagePath;
    _currency = sub?.currency ?? widget.accounts.firstOrNull?.currency ?? 'CNY';

    if (sub?.categoryId != null) {
      _selectedCategory = widget.categories
          .where((c) => c.id == sub!.categoryId)
          .firstOrNull;
    }
    if (sub?.accountId != null) {
      _selectedAccount = widget.accounts
          .where((a) => a.id == sub!.accountId)
          .firstOrNull;
    }
    _selectedAccount ??= widget.accounts.firstOrNull;
    _initialSignature = _signature();
  }

  /// Purpose: Release listeners, controllers, and other owned resources.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Releases owned resources and unregisters listeners.
  /// Notes: Call the superclass implementation in the expected lifecycle order.
  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    _trialDaysController.dispose();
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
                _isRestoringCopy
                    ? l10n.financeRestoreSubscription
                    : (_isEditing
                          ? l10n.financeEditSubscription
                          : l10n.financeAddSubscription),
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Quick-fill presets (only when adding)
              if (!_isEditing && !_isRestoringCopy) ...[
                Text(
                  l10n.financeSubscriptionPresets,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _presets.map((p) {
                    final (name, emoji) = p;
                    return ActionChip(
                      avatar: Text(emoji, style: const TextStyle(fontSize: 14)),
                      label: Text(name, style: const TextStyle(fontSize: 12)),
                      visualDensity: VisualDensity.compact,
                      onPressed: () => setState(() {
                        _nameController.text = name;
                        _selectedEmoji = emoji;
                        _imagePath = null;
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
              ],

              // Name
              TextField(
                controller: _nameController,
                autofocus: true,
                decoration: InputDecoration(labelText: l10n.financeName),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),

              // Emoji
              Text(l10n.financeEmoji, style: theme.textTheme.bodySmall),
              const SizedBox(height: 8),
              _buildImagePreview(theme),
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: _commonEmojis.map((emoji) {
                  final isSelected = emoji == _selectedEmoji;
                  return InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () => setState(() {
                      _selectedEmoji = isSelected ? null : emoji;
                      if (!isSelected) _imagePath = null;
                    }),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: isSelected
                            ? theme.colorScheme.primaryContainer
                            : null,
                        border: isSelected
                            ? Border.all(
                                color: theme.colorScheme.primary,
                                width: 2,
                              )
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),

              // Amount + Currency
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      decoration: InputDecoration(
                        labelText: l10n.financeAmount,
                        prefixText: '${currencySymbol(_currency)} ',
                        prefixStyle: TextStyle(
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _currency,
                      decoration: InputDecoration(
                        labelText: l10n.financeCurrency,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'CNY', child: Text('CNY')),
                        DropdownMenuItem(value: 'USD', child: Text('USD')),
                        DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                        DropdownMenuItem(value: 'GBP', child: Text('GBP')),
                        DropdownMenuItem(value: 'JPY', child: Text('JPY')),
                        DropdownMenuItem(value: 'CAD', child: Text('CAD')),
                        DropdownMenuItem(value: 'AUD', child: Text('AUD')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _currency = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Account picker
              if (widget.accounts.isNotEmpty)
                DropdownButtonFormField<String>(
                  initialValue: _selectedAccount?.id,
                  decoration: InputDecoration(
                    labelText: l10n.financeAccount,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: widget.accounts.map((a) {
                    final label = a.emoji != null
                        ? '${a.emoji} ${a.name}'
                        : a.name;
                    return DropdownMenuItem(value: a.id, child: Text(label));
                  }).toList(),
                  onChanged: (id) {
                    setState(() {
                      _selectedAccount = widget.accounts
                          .where((a) => a.id == id)
                          .firstOrNull;
                    });
                  },
                ),
              const SizedBox(height: 12),

              // Category picker
              if (widget.categories.isNotEmpty)
                DropdownButtonFormField<String>(
                  initialValue: _selectedCategory?.id,
                  decoration: InputDecoration(
                    labelText: l10n.financeCategory,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('—')),
                    ...widget.categories
                        .where((c) => c.type == TransactionType.expense)
                        .map((cat) {
                          final label = cat.emoji != null
                              ? '${cat.emoji} ${cat.name}'
                              : cat.name;
                          return DropdownMenuItem(
                            value: cat.id,
                            child: Text(label),
                          );
                        }),
                  ],
                  onChanged: (id) {
                    setState(() {
                      _selectedCategory = id != null
                          ? widget.categories
                                .where((c) => c.id == id)
                                .firstOrNull
                          : null;
                    });
                  },
                ),
              const SizedBox(height: 12),

              // Start date
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: Text(l10n.financeStartDate),
                trailing: Text(
                  '${_startDate.year}-${_startDate.month.toString().padLeft(2, '0')}-${_startDate.day.toString().padLeft(2, '0')}',
                ),
                onTap: () async {
                  final picked = await showAppDatePicker(
                    context: context,
                    initialDate: _startDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now().add(const Duration(days: 3650)),
                    title: l10n.financeStartDate,
                  );
                  if (picked != null) {
                    setState(() => _startDate = picked);
                  }
                },
              ),

              // Trial days
              TextField(
                controller: _trialDaysController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.financeTrialDays,
                  hintText: '0',
                ),
              ),
              const SizedBox(height: 12),

              // Billing cycle type
              SegmentedButton<BillingCycleType>(
                segments: [
                  ButtonSegment(
                    value: BillingCycleType.monthly,
                    label: Text(l10n.financeBillingCycleMonthly),
                  ),
                  ButtonSegment(
                    value: BillingCycleType.yearly,
                    label: Text(l10n.financeBillingCycleYearly),
                  ),
                ],
                selected: {_cycleType},
                onSelectionChanged: (set) =>
                    setState(() => _cycleType = set.first),
              ),
              const SizedBox(height: 12),

              // Interval
              DropdownButtonFormField<int>(
                initialValue: _billingInterval,
                decoration: InputDecoration(
                  labelText: l10n.financeInterval,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
                items: List.generate(12, (i) => i + 1)
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _billingInterval = v);
                },
              ),
              const SizedBox(height: 12),

              // Note
              TextField(
                controller: _noteController,
                decoration: InputDecoration(labelText: l10n.financeNote),
                textInputAction: TextInputAction.done,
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
                    child: Text(
                      _isRestoringCopy
                          ? l10n.financeRestoreSubscription
                          : (_isEditing ? l10n.commonSave : l10n.commonAdd),
                    ),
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
    _nameController.text.trim(),
    _amountController.text.trim(),
    _noteController.text.trim(),
    _trialDaysController.text.trim(),
    _startDate,
    _cycleType.name,
    _billingInterval,
    _currency,
    _selectedEmoji,
    _imagePath,
    _selectedCategory?.id,
    _selectedAccount?.id,
  ]);

  /// Purpose: Provide the internal submit helper for this file.
  /// Inputs: `guard`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _submit(UnsavedChangesController guard) {
    final amount = double.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final trialDays = int.tryParse(_trialDaysController.text.trim()) ?? 0;

    final sub = Subscription(
      id: _isRestoringCopy ? null : widget.subscription?.id,
      name: name,
      emoji: _selectedEmoji,
      imagePath: _imagePath,
      startDate: _startDate,
      trialDays: trialDays,
      billingCycleType: _cycleType,
      billingInterval: _billingInterval,
      amount: amount,
      currency: _currency,
      accountId: _selectedAccount?.id ?? '',
      categoryId: _selectedCategory?.id,
      note: _noteController.text.trim(),
      isActive: _isRestoringCopy
          ? true
          : (widget.subscription?.isActive ?? true),
      cancelledAt: _isRestoringCopy ? null : widget.subscription?.cancelledAt,
      cancelType: _isRestoringCopy ? null : widget.subscription?.cancelType,
    );

    // Check if we should ask about historical import
    // Only ask if first billing day (start + trial) is before today.
    final shouldAskImport = !_isEditing && _firstBillingDayBeforeToday(sub);

    if (shouldAskImport) {
      _askImportHistory(sub, guard);
    } else {
      guard.pop((sub: sub, importHistory: false));
    }
  }

  /// Purpose: Return whether a subscription's first billing day is before today.
  /// Inputs: `sub`.
  /// Returns: `bool`.
  /// Side effects: None.
  /// Notes: Date-only comparison prevents same-day new subscriptions from asking for history.
  bool _firstBillingDayBeforeToday(Subscription sub) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final first = sub.firstBillingDate;
    final firstDay = DateTime(first.year, first.month, first.day);
    return firstDay.isBefore(today);
  }

  /// Purpose: Provide the internal build image preview helper for this file.
  /// Inputs: `theme`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildImagePreview(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_imagePath != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: FutureBuilder<File>(
              future: ImageService.resolve(_imagePath!),
              builder: (context, snap) {
                if (!snap.hasData) return const SizedBox.shrink();
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: StoredImage(
                        snap.data!,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: -4,
                      right: -4,
                      child: GestureDetector(
                        onTap: () => setState(() => _imagePath = null),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.error,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            size: 12,
                            color: theme.colorScheme.onError,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        OutlinedButton.icon(
          icon: const Icon(Icons.image_outlined, size: 16),
          label: Text(
            _imagePath != null
                ? AppLocalizations.of(context)!.financeChangeImage
                : AppLocalizations.of(context)!.financePickImage,
          ),
          onPressed: () async {
            final path = await ImageService.pickAndSaveImage();
            if (path != null) {
              setState(() {
                _imagePath = path;
                _selectedEmoji = null;
              });
            }
          },
        ),
      ],
    );
  }

  /// Purpose: Provide the internal ask import history helper for this file.
  /// Inputs: `sub`, `guard`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _askImportHistory(Subscription sub, UnsavedChangesController guard) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.financeImportHistory),
        content: Text(l10n.financeImportHistoryDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonNo),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.commonYes),
          ),
        ],
      ),
    ).then((doImport) {
      if (mounted) {
        guard.pop((sub: sub, importHistory: doImport ?? false));
      }
    });
  }
}
