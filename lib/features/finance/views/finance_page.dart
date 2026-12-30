import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/status_colors.dart';
import '../../../shared/services/auto_sync_service.dart';
import '../../../shared/services/home_widget_service.dart';
import '../../../shared/services/image_service.dart';
import '../../../shared/widgets/stored_image.dart';
import '../../../shared/providers/app_settings.dart';
import '../../../shared/services/reminder_service.dart';
import '../../../shared/utils/adaptive_layout.dart';
import '../../../shared/utils/id_list_delta.dart';
import '../../../shared/widgets/adaptive_tile_grid.dart';
import '../../../shared/widgets/delete_confirm.dart';
import '../../ai/services/insight_prompts.dart';
import '../../ai/services/insight_service.dart';
import '../../ai/widgets/ai_insight_card.dart';
import '../models/finance.dart';
import '../services/balance_util.dart';
import '../services/exchange_rate_storage.dart';
import '../services/finance_insight_facts.dart';
import '../services/finance_storage.dart';
import '../services/subscription_processor.dart';
import '../services/subscription_summary.dart';
import '../widgets/add_transaction_dialog.dart';
import '../widgets/grouped_transaction_list.dart';
import '../widgets/subscription_avatar.dart';
import 'accounts_page.dart';
import 'analysis_page.dart';
import 'categories_page.dart';
import 'exchange_rates_page.dart';
import 'subscription_detail_page.dart';
import 'subscriptions_page.dart';

class FinancePage extends ConsumerStatefulWidget {
  /// Purpose: Create a finance page instance.
  /// Inputs: None.
  /// Returns: A new `FinancePage` instance.
  /// Side effects: None.
  /// Notes: None.
  const FinancePage({super.key});

  /// Purpose: Create the mutable state object for this widget.
  /// Inputs: None.
  /// Returns: A new `State` instance.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: None.
  @override
  ConsumerState<FinancePage> createState() => _FinancePageState();
}

class _FinancePageState extends ConsumerState<FinancePage> {
  List<Account> _accounts = [];
  List<Category> _categories = [];
  List<Transaction> _transactions = [];
  List<Subscription> _subscriptions = [];
  String _defaultCurrency = 'CNY';
  ExchangeRateData _rateData = ExchangeRateData(
    currentSnapshotId: '',
    snapshots: {},
  );
  int? _subscriptionReminderHour;
  int? _subscriptionReminderMinute;
  String? _subscriptionSortMode;
  List<String>? _subscriptionCustomOrder;
  Map<String, String> _accountSortModes = {};
  Map<String, List<String>> _accountCustomOrders = {};
  AccountPickerSettings _accountPickerSettings = const AccountPickerSettings();
  DateTime _settingsModifiedAt = DateTime.fromMillisecondsSinceEpoch(0);
  late DateTime _selectedFlowMonth;
  bool _loaded = false;
  String? _loadError;

  /// Serializes loads, saves, and sub-page commits (see `_io`).
  Future<void> _ioQueue = Future<void>.value();

  /// Purpose: Initialize listeners, controllers, and first-load work for this state object.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Registers listeners and may kick off asynchronous loading.
  /// Notes: Initializes the transaction flow filter to the current month.
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedFlowMonth = DateTime(now.year, now.month);
    ReminderService.instance.onRenewalsProcessed = _loadData;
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
    ReminderService.instance.onRenewalsProcessed = null;
    AutoSyncService.instance.removeOnLocalDataChanged(_loadData);
    HomeWidgetLaunch.pending.removeListener(_onWidgetLaunch);
    super.dispose();
  }

  /// Purpose: Run one finance load, save, or sub-page commit after the previous one.
  /// Inputs: `op` — the queued work.
  /// Returns: `Future<void>` completing (or failing) with `op`.
  /// Side effects: Advances `_ioQueue`.
  /// Notes: Internal helper used within this file only. `op` must never await
  /// `_loadData`, `_saveData`, or `_commitSubPage` (they enqueue), or the queue deadlocks;
  /// firing one without awaiting it is fine.
  Future<void> _io(Future<void> Function() op) {
    final next = _ioQueue.then((_) => op(), onError: (_) => op());
    _ioQueue = next.catchError((_) {});
    return next;
  }

  /// Purpose: Copy a loaded or merged finance dataset into page state.
  /// Inputs: `data`.
  /// Returns: None.
  /// Side effects: Mutates the page's finance fields; callers wrap it in `setState`.
  /// Notes: Internal helper used within this file only.
  void _applyFinanceData(FinanceData data) {
    _accounts = data.accounts;
    _categories = data.categories;
    _transactions = data.transactions;
    _subscriptions = data.subscriptions;
    _defaultCurrency = data.defaultCurrency;
    _subscriptionReminderHour = data.subscriptionReminderHour;
    _subscriptionReminderMinute = data.subscriptionReminderMinute;
    _subscriptionSortMode = data.subscriptionSortMode;
    _subscriptionCustomOrder = data.subscriptionCustomOrder;
    _accountSortModes = Map.of(data.accountSortModes);
    _accountCustomOrders = data.accountCustomOrders.map(
      (key, value) => MapEntry(key, List<String>.of(value)),
    );
    _accountPickerSettings = data.accountPickerSettings;
    _settingsModifiedAt = data.settingsModifiedAt;
  }

  /// Purpose: Snapshot the page's current finance state as a `FinanceData`.
  /// Inputs: None.
  /// Returns: `FinanceData`.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  FinanceData _currentFinanceData() => FinanceData(
    accounts: _accounts,
    categories: _categories,
    transactions: _transactions,
    subscriptions: _subscriptions,
    defaultCurrency: _defaultCurrency,
    settingsModifiedAt: _settingsModifiedAt,
    subscriptionReminderHour: _subscriptionReminderHour,
    subscriptionReminderMinute: _subscriptionReminderMinute,
    subscriptionSortMode: _subscriptionSortMode,
    subscriptionCustomOrder: _subscriptionCustomOrder,
    accountSortModes: _accountSortModes,
    accountCustomOrders: _accountCustomOrders,
    accountPickerSettings: _accountPickerSettings,
  );

  /// Purpose: Reload finance data and exchange rates from disk.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Serialized with saves through `_io`. Existing but unreadable finance data or
  /// exchange rates are shown as an error and never treated as an empty dataset.
  Future<void> _loadData() => _io(_loadDataNow);

  /// Purpose: Body of `_loadData`, run inside the I/O queue.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Reads finance and exchange-rate files and updates page state.
  /// Notes: Internal helper used within this file only.
  Future<void> _loadDataNow() async {
    FinanceData? data;
    ExchangeRateData rateData;
    try {
      data = await FinanceStorage.load();
      rateData = await ExchangeRateStorage.load();
    } catch (e) {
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
      if (data != null) _applyFinanceData(data);
      _rateData = rateData;
      _loaded = true;
    });
    _onWidgetLaunch();
    // Update subscription reminder data
    _updateReminderService();
    // Auto-generate subscription transactions for billing dates that have passed
    if (_subscriptions.isNotEmpty) {
      _processSubscriptions();
    }
  }

  /// For each active subscription, generate transactions for overdue billing dates.
  /// Purpose: Provide the internal process subscriptions helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. Enqueues a save without
  /// awaiting it, so it is safe to call from inside the I/O queue.
  void _processSubscriptions() {
    final result = SubscriptionProcessor.process(_subscriptions, _transactions);
    if (result.changed) {
      setState(() {
        _subscriptions = result.subs;
        _transactions = [..._transactions, ...result.txs];
      });
      _saveData();
    }
  }

  /// Purpose: Tell the user that finance writes are blocked by an unreadable file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: Shows a snackbar when mounted.
  /// Notes: Internal helper used within this file only.
  void _showWriteBlocked() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context)!.financeDataWriteBlocked),
      ),
    );
  }

  /// Purpose: Save the page's in-memory finance state.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Serialized with loads through `_io`. Refuses to save while the current finance
  /// file is unreadable so a corrupted file cannot be overwritten by empty in-memory state.
  Future<void> _saveData() => _io(_saveDataNow);

  /// Purpose: Body of `_saveData`, run inside the I/O queue.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Writes `finance_data.json` and notifies auto-sync and reminders.
  /// Notes: Internal helper used within this file only.
  Future<void> _saveDataNow() async {
    if (_loadError != null) {
      _showWriteBlocked();
      return;
    }
    await FinanceStorage.save(_currentFinanceData());
    AutoSyncService.instance.notifySaved();
    _updateReminderService();
  }

  /// Purpose: Merge one sub-page callback's list edits into the current file and save.
  /// Inputs: optional per-list deltas; `after` runs once the commit has finished.
  /// Returns: `Future<void>`.
  /// Side effects: Reads and writes `finance_data.json`, updates page state, notifies
  /// auto-sync and reminders.
  /// Notes: v1.5.2 merge-by-id: the file is re-read inside the I/O queue and only the
  /// records the sub-page changed are replayed onto it, so a subscription renewal or a
  /// local-API write made while the sub-page was open is no longer overwritten by the
  /// sub-page's stale whole list. `after` runs outside the queue.
  Future<void> _commitSubPage({
    IdListDelta<Account>? accounts,
    IdListDelta<Category>? categories,
    IdListDelta<Transaction>? transactions,
    IdListDelta<Subscription>? subscriptions,
    VoidCallback? after,
  }) async {
    await _io(() async {
      if (_loadError != null) {
        _showWriteBlocked();
        return;
      }
      FinanceData? fresh;
      try {
        fresh = await FinanceStorage.load();
      } catch (e) {
        if (mounted) setState(() => _loadError = e.toString());
        _showWriteBlocked();
        return;
      }
      final base = fresh ?? _currentFinanceData();
      final merged = base.copyWith(
        accounts: accounts?.applyTo(base.accounts),
        categories: categories?.applyTo(base.categories),
        transactions: transactions?.applyTo(base.transactions),
        subscriptions: subscriptions?.applyTo(base.subscriptions),
      );
      await FinanceStorage.save(merged);
      if (mounted) {
        setState(() => _applyFinanceData(merged));
      } else {
        _applyFinanceData(merged);
      }
      AutoSyncService.instance.notifySaved();
      _updateReminderService();
    });
    if (mounted) after?.call();
  }

  /// Purpose: Provide the internal update reminder service helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _updateReminderService() {
    ReminderService.instance.updateSubscriptionData(
      subscriptions: _subscriptions,
      reminderHour: _subscriptionReminderHour,
      reminderMinute: _subscriptionReminderMinute,
    );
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
    final request = HomeWidgetLaunch.take(const {
      HomeWidgetService.financeKind,
    });
    if (request == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (request.action == 'add') _addTransaction();
    });
  }

  /// Purpose: Provide the internal add transaction helper for this file.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _addTransaction() async {
    final tx = await showDialog<Transaction>(
      context: context,
      builder: (_) => AddTransactionDialog(
        categories: _categories,
        accounts: _accounts,
        currentSnapshotId: _rateData.currentSnapshotId,
        defaultCurrency: _defaultCurrency,
        accountPickerSettings: _accountPickerSettings,
      ),
    );
    if (tx != null) {
      setState(() => _transactions.insert(0, tx));
      await _saveData();
    }
  }

  /// Purpose: Provide the internal delete transaction helper for this file.
  /// Inputs: `tx`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _deleteTransaction(Transaction tx) {
    setState(() {
      _transactions.removeWhere((t) => t.id == tx.id);
    });
    _saveData();
  }

  /// Purpose: Provide the internal edit transaction helper for this file.
  /// Inputs: `tx`.
  /// Returns: `Future<void>`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Future<void> _editTransaction(Transaction tx) async {
    final updated = await showDialog<Transaction>(
      context: context,
      builder: (_) => AddTransactionDialog(
        categories: _categories,
        accounts: _accounts,
        transaction: tx,
        currentSnapshotId: _rateData.currentSnapshotId,
        defaultCurrency: _defaultCurrency,
        accountPickerSettings: _accountPickerSettings,
      ),
    );
    if (updated != null) {
      setState(() {
        final index = _transactions.indexWhere((t) => t.id == updated.id);
        if (index != -1) _transactions[index] = updated;
      });
      await _saveData();
    }
  }

  /// Purpose: Let the user select the month shown on the finance home flow.
  /// Inputs: None.
  /// Returns: `Future<void>`.
  /// Side effects: Opens a month picker dialog and updates the selected month.
  /// Notes: The dialog stores only a year/month pair; no day-level filtering is involved.
  Future<void> _pickFlowMonth() async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) {
        var year = _selectedFlowMonth.year;
        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: Text(l10n.financeByMonth),
            content: SizedBox(
              width: 320,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => setDialogState(() => year--),
                      ),
                      Text(
                        '$year',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => setDialogState(() => year++),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(12, (index) {
                      final month = index + 1;
                      final selected =
                          year == _selectedFlowMonth.year &&
                          month == _selectedFlowMonth.month;
                      return ChoiceChip(
                        label: Text(
                          DateFormat.MMM(
                            l10n.localeName,
                          ).format(DateTime(year, month)),
                        ),
                        selected: selected,
                        onSelected: (_) {
                          Navigator.pop(context, DateTime(year, month));
                        },
                      );
                    }),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.commonCancel),
              ),
            ],
          ),
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedFlowMonth = DateTime(picked.year, picked.month));
    }
  }

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final monthLabel = DateFormat('yyyy-MM').format(_selectedFlowMonth);
    final l10n = AppLocalizations.of(context)!;

    // Calculate summaries with currency conversion
    final currentRates = _rateData.currentRates;
    final startOfMonth = DateTime(
      _selectedFlowMonth.year,
      _selectedFlowMonth.month,
    );
    final startOfNextMonth = DateTime(
      _selectedFlowMonth.year,
      _selectedFlowMonth.month + 1,
    );
    final monthTransactions = _transactions
        .where(
          (t) =>
              !t.date.isBefore(startOfMonth) &&
              t.date.isBefore(startOfNextMonth),
        )
        .toList();

    // Currency pairs that fell back to 1:1 because no rate path exists;
    // surfaced as a warning under the summary so totals are not silently wrong.
    final missingRatePairs = <String>{};
    void trackMissingRate(String from, String to) {
      missingRatePairs.add('$from→$to');
    }

    final monthExpense = monthTransactions
        .where((t) => t.type == TransactionType.expense)
        .fold(
          0.0,
          (sum, t) =>
              sum +
              convertCurrency(
                _rateData.ratesAt(t.rateSnapshotId),
                t.amount,
                t.currency,
                _defaultCurrency,
                onMissingRate: trackMissingRate,
              ),
        );
    final monthIncome = monthTransactions
        .where((t) => t.type == TransactionType.income)
        .fold(
          0.0,
          (sum, t) =>
              sum +
              convertCurrency(
                _rateData.ratesAt(t.rateSnapshotId),
                t.amount,
                t.currency,
                _defaultCurrency,
                onMissingRate: trackMissingRate,
              ),
        );
    // Total assets = sum of all account balances converted to default currency.
    // One pass over the transactions instead of one pass per account.
    final balances = _accounts.isEmpty
        ? const <String, double>{}
        : accountBalances(_accounts, _transactions, _rateData);
    final totalAssets = _accounts.isEmpty
        ? monthIncome - monthExpense
        : _accounts.fold(0.0, (sum, a) {
            final bal = balances[a.id] ?? 0.0;
            return sum +
                convertCurrency(
                  currentRates,
                  bal,
                  a.currency,
                  _defaultCurrency,
                  onMissingRate: trackMissingRate,
                );
          });

    // Upcoming renewals (within 3 days)
    final upcomingSubs = upcomingSubscriptions(_subscriptions, days: 3);

    // Active subscriptions in the same order the subscriptions page uses, and
    // the same three figures it shows, for the two-pane overview.
    final activeSubs = sortSubscriptions(
      _subscriptions.where((s) => s.isActive).toList(),
      mode: _subscriptionSortMode ?? subscriptionSortNextRenewal,
      customOrder: _subscriptionCustomOrder ?? const [],
    );
    final subscriptionSummary = summarizeSubscriptions(
      subscriptions: _subscriptions,
      transactions: _transactions,
      rateData: _rateData,
      defaultCurrency: _defaultCurrency,
    );

    // The gate reads the whole screen's shape; the capacity reads the width the
    // transaction list actually gets, which is the screen less the navigation
    // rail and less the left pane when both panes are showing.
    final settings = ref.watch(appSettingsProvider);
    final screen = MediaQuery.sizeOf(context);
    final twoPane = canSplitLayout(screen.width, screen.height);
    final contentWidth = shellContentWidth(screen.width, context: context);
    final leftPaneWidth = financeLeftPaneWidth(contentWidth);
    final listWidth = twoPane ? contentWidth - leftPaneWidth - 1 : contentWidth;
    final listCapacity = twoPane
        ? columnCapacity(
            listWidth,
            minItemWidth: transactionTileMinWidth,
            maxColumns: transactionMaxColumns,
          )
        : 1;
    final listColumns = listColumnCount(
      screenWidth: screen.width,
      screenHeight: screen.height,
      contentWidth: listWidth,
      minItemWidth: transactionTileMinWidth,
      preference: settings.financeListColumns,
      maxColumns: transactionMaxColumns,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.financeTitle),
        actions: [
          listColumnsButton(
            context,
            preference: settings.financeListColumns,
            capacity: listCapacity,
            maxColumns: transactionMaxColumns,
            onChanged: (value) => ref
                .read(appSettingsProvider.notifier)
                .setFinanceListColumns(value),
          ),
          IconButton(
            icon: const Icon(Icons.account_balance),
            tooltip: l10n.financeAccounts,
            onPressed: _loadError == null ? () => _openAccounts(context) : null,
          ),
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            tooltip: l10n.financeAnalysis,
            onPressed: _loadError == null ? () => _openAnalysis(context) : null,
          ),
          IconButton(
            icon: const Icon(Icons.repeat),
            tooltip: l10n.financeSubscriptions,
            onPressed: _loadError == null
                ? () => _openSubscriptions(context)
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            tooltip: l10n.financeAccountsCategories,
            onPressed: _loadError == null
                ? () {
                    _showFinanceMenu(context);
                  }
                : null,
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : _loadError != null
          ? _FinanceDataError(message: _loadError!, onRetry: _loadData)
          : _FinanceBody(
              twoPane: twoPane,
              leftPaneWidth: leftPaneWidth,
              summaryBlocks: [
                // L1: Summary cards
                _SummaryHeader(
                  monthLabel: monthLabel,
                  monthExpense: monthExpense,
                  monthIncome: monthIncome,
                  totalAssets: totalAssets,
                  currencyCode: _defaultCurrency,
                  missingRatePairs: missingRatePairs.toList()..sort(),
                  onPreviousMonth: () => setState(() {
                    _selectedFlowMonth = DateTime(
                      _selectedFlowMonth.year,
                      _selectedFlowMonth.month - 1,
                    );
                  }),
                  onNextMonth: () => setState(() {
                    _selectedFlowMonth = DateTime(
                      _selectedFlowMonth.year,
                      _selectedFlowMonth.month + 1,
                    );
                  }),
                  onPickMonth: _pickFlowMonth,
                ),
                const Divider(height: 1),

                // Upcoming renewals
                if (upcomingSubs.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.notifications_active,
                              size: 16,
                              color: theme.colorScheme.error,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.financeUpcomingRenewals,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.error,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          height: 40,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: upcomingSubs.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              final (sub, _) = upcomingSubs[index];
                              final cat = sub.categoryId != null
                                  ? _categories
                                        .where((c) => c.id == sub.categoryId)
                                        .firstOrNull
                                  : null;
                              final icon = sub.emoji ?? cat?.emoji;
                              return Chip(
                                avatar: icon != null
                                    ? Text(
                                        icon,
                                        style: const TextStyle(fontSize: 14),
                                      )
                                    : const Icon(Icons.repeat, size: 14),
                                label: Text(
                                  sub.name,
                                  style: theme.textTheme.bodySmall,
                                ),
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                if (upcomingSubs.isNotEmpty) const Divider(height: 1),

                // On-device AI insight (v1.5.0). Collapsed to one preview
                // line when stacked, so a phone keeps its transaction list in
                // view; empty while AI is off or unsupported.
                AiInsightCard(
                  module: InsightModule.finance,
                  compact: !twoPane,
                  sections: [
                    AiInsightSection(l10n.aiFinanceFlow, const {
                      'flowSummary',
                      'flowAdvice',
                    }),
                    AiInsightSection(l10n.aiFinanceSubscriptions, const {
                      'subSummary',
                      'subAdvice',
                    }),
                  ],
                  buildRequest: (language, now) {
                    final facts = buildFinanceInsightFacts(
                      now: now,
                      accounts: _accounts,
                      categories: _categories,
                      transactions: _transactions,
                      subscriptions: _subscriptions,
                      rateData: _rateData,
                      defaultCurrency: _defaultCurrency,
                    );
                    return facts == null
                        ? null
                        : AiInsightRequest(
                            facts: facts,
                            language: language,
                            now: now,
                          );
                  },
                ),

                // Subscription overview — two-pane only. Stacked, this block
                // would push the first transaction further down a phone, which
                // is the very cost the split exists to remove; there the
                // subscriptions page is one tap away instead.
                if (twoPane && activeSubs.isNotEmpty)
                  _SubscriptionOverview(
                    paneWidth: leftPaneWidth,
                    summary: subscriptionSummary,
                    active: activeSubs,
                    categories: _categories,
                    accounts: _accounts,
                    currencyCode: _defaultCurrency,
                    onOpenAll: () => _openSubscriptions(context),
                    onOpenDetail: _openSubscriptionDetail,
                  ),
              ],
              transactionHeader: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(
                  children: [
                    Icon(
                      Icons.receipt_long,
                      size: 20,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.financeTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              transactionList: monthTransactions.isEmpty
                  ? SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          l10n.financeNoTransactions,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  : buildGroupedTransactionList(
                      context,
                      List.of(monthTransactions)
                        ..sort((a, b) => b.date.compareTo(a.date)),
                      (tx) => Dismissible(
                        key: ValueKey(tx.id),
                        direction: DismissDirection.horizontal,
                        background: Container(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          color: theme.colorScheme.primary,
                          child: Icon(
                            Icons.edit_outlined,
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                        secondaryBackground: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          color: theme.colorScheme.error,
                          child: Icon(
                            Icons.delete_outline,
                            color: theme.colorScheme.onError,
                          ),
                        ),
                        confirmDismiss: (direction) async {
                          if (direction == DismissDirection.startToEnd) {
                            _editTransaction(tx);
                            return false;
                          }
                          return confirmDelete(
                            context,
                            l10n.financeThisTransaction,
                          );
                        },
                        onDismissed: (_) => _deleteTransaction(tx),
                        child: _TransactionTile(
                          transaction: tx,
                          categories: _categories,
                          accounts: _accounts,
                        ),
                      ),
                      columns: listColumns,
                      sliver: true,
                    ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadError == null ? _addTransaction : null,
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Purpose: Provide the internal pick default currency helper for this file.
  /// Inputs: None.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _pickDefaultCurrency() {
    final l10n = AppLocalizations.of(context)!;
    const currencies = [
      'CNY',
      'USD',
      'EUR',
      'GBP',
      'JPY',
      'CAD',
      'AUD',
      'TWD',
      'HKD',
      'SGD',
      'KRW',
      'CHF',
      'NZD',
      'INR',
    ];
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n.financeCurrency),
        children: currencies
            .map(
              (c) => SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context);
                  setState(() => _defaultCurrency = c);
                  _saveData();
                },
                child: Text(
                  '${currencySymbol(c)}  $c${c == _defaultCurrency ? '  ✓' : ''}',
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  /// Purpose: Provide the internal open accounts helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. List edits reported by the
  /// sub-page are committed merge-by-id through `_commitSubPage` (v1.5.2).
  void _openAccounts(BuildContext context) {
    final accountBase = IdListBaseline<Account>(_accounts, (a) => a.id);
    final txBase = IdListBaseline<Transaction>(_transactions, (t) => t.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AccountsPage(
          accounts: _accounts,
          transactions: _transactions,
          categories: _categories,
          rateData: _rateData,
          sortModes: _accountSortModes,
          customOrders: _accountCustomOrders,
          accountPickerSettings: _accountPickerSettings,
          onChanged: (a) {
            _commitSubPage(accounts: accountBase.take(a));
          },
          onTransactionsChanged: (t) {
            _commitSubPage(transactions: txBase.take(t));
          },
          onSortChanged: (modes, orders) {
            setState(() {
              _accountSortModes = Map.of(modes);
              _accountCustomOrders = orders.map(
                (key, value) => MapEntry(key, List<String>.of(value)),
              );
              _settingsModifiedAt = DateTime.now().toUtc();
            });
            _saveData();
          },
          onAccountPickerSettingsChanged: (settings) {
            setState(() {
              _accountPickerSettings = settings;
              _settingsModifiedAt = DateTime.now().toUtc();
            });
            _saveData();
          },
        ),
      ),
    );
  }

  /// Purpose: Provide the internal open analysis helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. List edits reported by the
  /// sub-page are committed merge-by-id through `_commitSubPage` (v1.5.2).
  void _openAnalysis(BuildContext context) {
    final txBase = IdListBaseline<Transaction>(_transactions, (t) => t.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AnalysisPage(
          transactions: _transactions,
          categories: _categories,
          accounts: _accounts,
          rateData: _rateData,
          defaultCurrency: _defaultCurrency,
          accountPickerSettings: _accountPickerSettings,
          onTransactionsChanged: (t) {
            _commitSubPage(transactions: txBase.take(t));
          },
        ),
      ),
    );
  }

  /// Purpose: Provide the internal open subscriptions helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only. List edits reported by the
  /// sub-page are committed merge-by-id through `_commitSubPage` (v1.5.2).
  void _openSubscriptions(BuildContext context) {
    final subBase = IdListBaseline<Subscription>(_subscriptions, (s) => s.id);
    final txBase = IdListBaseline<Transaction>(_transactions, (t) => t.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SubscriptionsPage(
          subscriptions: _subscriptions,
          transactions: _transactions,
          categories: _categories,
          accounts: _accounts,
          rateData: _rateData,
          defaultCurrency: _defaultCurrency,
          accountPickerSettings: _accountPickerSettings,
          reminderHour: _subscriptionReminderHour,
          reminderMinute: _subscriptionReminderMinute,
          sortMode: _subscriptionSortMode,
          customOrder: _subscriptionCustomOrder,
          onSubscriptionsChanged: (s) {
            _commitSubPage(
              subscriptions: subBase.take(s),
              after: _processSubscriptions,
            );
          },
          onTransactionsChanged: (t) {
            _commitSubPage(transactions: txBase.take(t));
          },
          onReminderChanged: (hour, minute) {
            setState(() {
              _subscriptionReminderHour = hour;
              _subscriptionReminderMinute = minute;
            });
            _saveData();
          },
          onSortChanged: (mode, order) {
            setState(() {
              _subscriptionSortMode = mode;
              _subscriptionCustomOrder = order;
              _settingsModifiedAt = DateTime.now().toUtc();
            });
            _saveData();
          },
        ),
      ),
    );
  }

  /// Purpose: Open one subscription's detail page from the home overview.
  /// Inputs: `sub`.
  /// Returns: None.
  /// Side effects: Pushes `SubscriptionDetailPage`; transaction edits made
  /// there are committed merge-by-id through `_commitSubPage`.
  /// Notes: Wired exactly as the subscriptions page wires its own tile tap, so
  /// a subscription behaves the same whichever list it was tapped in.
  void _openSubscriptionDetail(Subscription sub) {
    final txBase = IdListBaseline<Transaction>(_transactions, (t) => t.id);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SubscriptionDetailPage(
          subscription: sub,
          transactions: _transactions,
          categories: _categories,
          accounts: _accounts,
          rateData: _rateData,
          defaultCurrency: _defaultCurrency,
          accountPickerSettings: _accountPickerSettings,
          onTransactionsChanged: (t) {
            _commitSubPage(transactions: txBase.take(t));
          },
        ),
      ),
    );
  }

  /// Purpose: Provide the internal show finance menu helper for this file.
  /// Inputs: `context`.
  /// Returns: None.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  void _showFinanceMenu(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.category),
              title: Text(l10n.financeCategories),
              onTap: () {
                Navigator.pop(context);
                final categoryBase = IdListBaseline<Category>(
                  _categories,
                  (c) => c.id,
                );
                final txBase = IdListBaseline<Transaction>(
                  _transactions,
                  (t) => t.id,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CategoriesPage(
                      categories: _categories,
                      transactions: _transactions,
                      accounts: _accounts,
                      rateData: _rateData,
                      defaultCurrency: _defaultCurrency,
                      accountPickerSettings: _accountPickerSettings,
                      onChanged: (c) {
                        _commitSubPage(categories: categoryBase.take(c));
                      },
                      onTransactionsChanged: (t) {
                        _commitSubPage(transactions: txBase.take(t));
                      },
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.currency_exchange),
              title: Text(l10n.financeExchangeRates),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ExchangeRatesPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.money),
              title: Text(l10n.financeCurrency),
              trailing: Text(_defaultCurrency),
              onTap: () {
                Navigator.pop(context);
                _pickDefaultCurrency();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FinanceBody extends StatelessWidget {
  final bool twoPane;
  final double leftPaneWidth;
  final List<Widget> summaryBlocks;
  final Widget transactionHeader;

  /// A sliver: the grouped list, or a fill-remaining empty message.
  final Widget transactionList;

  /// Purpose: Create a finance body instance.
  /// Inputs: `twoPane`, `leftPaneWidth`, `summaryBlocks`, `transactionHeader`, `transactionList`.
  /// Returns: A new `_FinanceBody` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only. The three content
  /// slots are built once by the page and arranged two ways here, so the two
  /// layouts can never show different content — with one deliberate exception
  /// the page itself makes: the subscription overview is added to
  /// `summaryBlocks` only in the two-pane arrangement, because it fills a pane
  /// that would otherwise sit empty, while stacked it would push the first
  /// transaction further down a phone. The on-device AI card (v1.5.0) is in
  /// both, but collapsed to a single preview line when stacked.
  const _FinanceBody({
    required this.twoPane,
    required this.leftPaneWidth,
    required this.summaryBlocks,
    required this.transactionHeader,
    required this.transactionList,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: On a window the app-wide split rule allows, the month summary and
  /// the upcoming-renewal strip keep a fixed pane on the left while the
  /// transaction list — the thing the user actually reads — takes the rest.
  /// Stacked, that summary spends up to a third of a phone's height before the
  /// first transaction appears. The left pane scrolls in its own right because
  /// a long renewal strip plus the summary can outgrow a compact height, which
  /// the split rule still admits at 480. Stacked, the summary and the list
  /// scroll as one page (v1.8.2), so the summary scrolls away instead of
  /// squeezing the list; `transactionList` is a sliver for that reason.
  @override
  Widget build(BuildContext context) {
    if (!twoPane) {
      // One scroll for the whole page (v1.8.2): with the summary fixed above
      // an `Expanded` list, an opened AI card or a short window left the list
      // only a sliver of height to scroll in.
      return CustomScrollView(
        slivers: [
          SliverList.list(children: [...summaryBlocks, transactionHeader]),
          transactionList,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: leftPaneWidth,
          child: ListView(children: summaryBlocks),
        ),
        const VerticalDivider(width: 1),
        Expanded(
          child: Column(
            children: [
              transactionHeader,
              Expanded(child: CustomScrollView(slivers: [transactionList])),
            ],
          ),
        ),
      ],
    );
  }
}

class _FinanceDataError extends StatelessWidget {
  final String message;
  final Future<void> Function() onRetry;

  /// Purpose: Show a blocking finance data read error.
  /// Inputs: `message`, `onRetry`.
  /// Returns: A new `_FinanceDataError` instance.
  /// Side effects: None.
  /// Notes: Keeps write actions unavailable while the finance JSON is unreadable.
  const _FinanceDataError({required this.message, required this.onRetry});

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
              l10n.financeDataUnreadableTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.financeDataUnreadableMessage,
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
              label: Text(l10n.financeDataRetry),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryHeader extends StatelessWidget {
  final String monthLabel;
  final double monthExpense;
  final double monthIncome;
  final double totalAssets;
  final String currencyCode;
  final List<String> missingRatePairs;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;
  final VoidCallback onPickMonth;

  /// Purpose: Create a summary header instance.
  /// Inputs: Monthly totals, currency pairs lacking exchange rates, and month navigation callbacks.
  /// Returns: A new `_SummaryHeader` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  const _SummaryHeader({
    required this.monthLabel,
    required this.monthExpense,
    required this.monthIncome,
    required this.totalAssets,
    required this.currencyCode,
    required this.missingRatePairs,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onPickMonth,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final numberFormat = NumberFormat('#,##0.00');
    final sym = currencySymbol(currencyCode);
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: onPreviousMonth,
              ),
              TextButton.icon(
                onPressed: onPickMonth,
                icon: const Icon(Icons.calendar_month, size: 16),
                label: Text(monthLabel),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: onNextMonth,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  label: l10n.financeExpense,
                  value: '$sym${numberFormat.format(monthExpense)}',
                  color: theme.colorScheme.error,
                  icon: Icons.arrow_downward,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SummaryCard(
                  label: l10n.financeIncome,
                  value: '$sym${numberFormat.format(monthIncome)}',
                  color: StatusColors.income(theme.colorScheme),
                  icon: Icons.arrow_upward,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.financeTotalAssets,
                    style: theme.textTheme.titleSmall,
                  ),
                  Text(
                    '$sym${numberFormat.format(totalAssets)}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: totalAssets >= 0
                          ? StatusColors.income(theme.colorScheme)
                          : theme.colorScheme.error,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (missingRatePairs.isNotEmpty) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 14,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    l10n.financeMissingRateWarning(missingRatePairs.join(', ')),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  /// Purpose: Create a summary card instance.
  /// Inputs: None.
  /// Returns: A new `_SummaryCard` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 14, color: color),
                const SizedBox(width: 4),
                Text(label, style: theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubscriptionOverview extends StatelessWidget {
  final double paneWidth;
  final SubscriptionSummary summary;
  final List<Subscription> active;
  final List<Category> categories;
  final List<Account> accounts;
  final String currencyCode;
  final VoidCallback onOpenAll;
  final void Function(Subscription) onOpenDetail;

  /// Purpose: Create the summary pane's subscription overview.
  /// Inputs: `paneWidth` — the left pane's width, which decides how many
  /// statistic cards share a row; `summary`; `active` — the active
  /// subscriptions, already sorted; lookup lists; and the two tap callbacks.
  /// Returns: A new `_SubscriptionOverview` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only. Shown only when the
  /// finance page is split and there is at least one active subscription —
  /// whenever a block can render to nothing, it belongs in the gate.
  const _SubscriptionOverview({
    required this.paneWidth,
    required this.summary,
    required this.active,
    required this.categories,
    required this.accounts,
    required this.currencyCode,
    required this.onOpenAll,
    required this.onOpenDetail,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: The subscriptions page's three statistics and its active list,
  /// without its reminder controls, its historical list, or its own upcoming
  /// strip — the home page already shows one directly above this block. The
  /// statistic cards pack two or three to a row from the pane's own width
  /// rather than always three, because at the pane's 280 floor three cards
  /// would truncate every amount.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final numberFormat = NumberFormat('#,##0.00');
    final sym = currencySymbol(currencyCode);
    final statColumns = columnCapacity(
      paneWidth - 32,
      minItemWidth: subscriptionStatMinWidth,
      gap: summaryCardGap,
      maxColumns: 3,
    );
    final stats = [
      (
        l10n.financeMonthlyDue,
        summary.monthlyDue,
        theme.colorScheme.error,
        Icons.calendar_today,
      ),
      (
        l10n.financeMonthlyAvg,
        summary.monthlyAvg,
        theme.colorScheme.primary,
        Icons.trending_down,
      ),
      (
        l10n.financeYearlyAvg,
        summary.yearlyAvg,
        theme.colorScheme.tertiary,
        Icons.date_range,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 8, 0),
          child: Row(
            children: [
              Icon(Icons.repeat, size: 16, color: theme.colorScheme.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.financeSubscriptions,
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                tooltip: l10n.financeSubscriptions,
                visualDensity: VisualDensity.compact,
                onPressed: onOpenAll,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: adaptiveTileRows(
              columns: statColumns,
              itemCount: stats.length,
              gap: summaryCardGap,
              itemBuilder: (i) {
                final (label, value, color, icon) = stats[i];
                return _SummaryCard(
                  label: label,
                  value: '$sym${numberFormat.format(value)}',
                  color: color,
                  icon: icon,
                );
              },
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text(
            l10n.financeActiveSubscriptions,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        for (final sub in active)
          _SubscriptionOverviewTile(
            subscription: sub,
            category: sub.categoryId != null
                ? categories.where((c) => c.id == sub.categoryId).firstOrNull
                : null,
            account: accounts.where((a) => a.id == sub.accountId).firstOrNull,
            onTap: () => onOpenDetail(sub),
          ),
        const SizedBox(height: 8),
      ],
    );
  }
}

class _SubscriptionOverviewTile extends StatelessWidget {
  final Subscription subscription;
  final Category? category;
  final Account? account;
  final VoidCallback onTap;

  /// Purpose: Create one read-only row of the subscription overview.
  /// Inputs: `subscription`, the resolved `category` and `account`, `onTap`.
  /// Returns: A new `_SubscriptionOverviewTile` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only. Read-only on purpose:
  /// editing, cancelling and restoring stay on the subscriptions page, so the
  /// home page does not grow a second copy of those flows.
  const _SubscriptionOverviewTile({
    required this.subscription,
    required this.category,
    required this.account,
    required this.onTap,
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: The subtitle carries the billing cycle and the next billing date —
  /// or the expiry date for an at-expiry cancellation — and nothing else, so a
  /// row stays one line in the narrow pane.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final sub = subscription;
    final cycleLabel = sub.billingCycleType == BillingCycleType.monthly
        ? l10n.financeEveryXMonths(sub.billingInterval)
        : l10n.financeEveryXYears(sub.billingInterval);
    String? nextLabel;
    if (sub.nextBillingDate != null) {
      final date = DateFormat('yyyy-MM-dd').format(sub.nextBillingDate!);
      nextLabel = sub.cancelType == CancelType.atExpiry
          ? '${l10n.financeExpiryDate}: $date'
          : '${l10n.financeNextBilling}: $date';
    }
    return ListTile(
      dense: true,
      leading: SubscriptionAvatar(
        subscription: sub,
        account: account,
        category: category,
      ),
      title: Text(
        sub.name.isNotEmpty ? sub.name : l10n.financeSubscription,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        [cycleLabel, ?nextLabel].join('  •  '),
        style: theme.textTheme.bodySmall,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        '${currencySymbol(sub.currency)}${sub.amount.toStringAsFixed(2)}',
        style: theme.textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.error,
        ),
      ),
      onTap: onTap,
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final List<Category> categories;
  final List<Account> accounts;

  /// Purpose: Create a transaction tile instance.
  /// Inputs: `accounts`.
  /// Returns: A new `_TransactionTile` instance.
  /// Side effects: None.
  /// Notes: Internal helper used within this file only.
  const _TransactionTile({
    required this.transaction,
    required this.categories,
    this.accounts = const [],
  });

  /// Purpose: Build the current widget subtree for the active UI state.
  /// Inputs: `context`.
  /// Returns: The widget tree for the current state.
  /// Side effects: Creates UI widgets from the current state.
  /// Notes: Keep this method cheap because Flutter may call it often.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isExpense = transaction.type == TransactionType.expense;
    final isTransfer = transaction.type == TransactionType.transfer;
    final dateStr = DateFormat('MM-dd HH:mm').format(transaction.date);
    final sign = isExpense ? '-' : (isTransfer ? '' : '+');
    final color = isExpense
        ? theme.colorScheme.error
        : StatusColors.income(theme.colorScheme);

    // Resolve category
    final cat = transaction.categoryId != null
        ? categories.where((c) => c.id == transaction.categoryId).firstOrNull
        : null;
    final catLabel = cat != null
        ? (cat.emoji != null ? '${cat.emoji} ${cat.name}' : cat.name)
        : null;

    // Resolve account name
    final account = accounts.isNotEmpty
        ? accounts.where((a) => a.id == transaction.accountId).firstOrNull
        : null;

    String? accountLabel;
    if (account != null) {
      accountLabel = account.emoji != null
          ? '${account.emoji} ${account.name}'
          : account.name;
    }

    final subtitleParts = <String>[
      if (transaction.note.isNotEmpty) transaction.note,
      ?accountLabel,
      dateStr,
    ];

    final l10n = AppLocalizations.of(context)!;
    final typeLabel = switch (transaction.type) {
      TransactionType.expense => l10n.financeExpense,
      TransactionType.income => l10n.financeIncome,
      TransactionType.transfer => l10n.financeTransfer,
    };

    return ListTile(
      leading: _buildLeading(account, cat, isExpense, isTransfer, color, theme),
      title: Text(catLabel ?? typeLabel),
      subtitle: Text(
        subtitleParts.join('  •  '),
        style: theme.textTheme.bodySmall,
      ),
      trailing: Text(
        '$sign${currencySymbol(transaction.currency)}${transaction.amount.toStringAsFixed(2)}',
        style: theme.textTheme.bodyLarge?.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// Purpose: Provide the internal build leading helper for this file.
  /// Inputs: Key parameters such as `account`, `cat`, `isExpense`, `isTransfer`.
  /// Returns: `Widget`.
  /// Side effects: May update UI state or trigger user-facing flows.
  /// Notes: Internal helper used within this file only.
  Widget _buildLeading(
    Account? account,
    Category? cat,
    bool isExpense,
    bool isTransfer,
    Color color,
    ThemeData theme,
  ) {
    /// Purpose: Build the fallback finance transaction avatar.
    /// Inputs: None.
    /// Returns: `Widget`.
    /// Side effects: None.
    /// Notes: Internal helper used within this function only.
    Widget defaultAvatar() => CircleAvatar(
      backgroundColor: color.withValues(alpha: 0.1),
      child: cat?.emoji != null
          ? Text(cat!.emoji!, style: const TextStyle(fontSize: 18))
          : Icon(
              isExpense
                  ? Icons.remove
                  : isTransfer
                  ? Icons.swap_horiz
                  : Icons.add,
              color: color,
              size: 20,
            ),
    );

    if (account?.imagePath != null) {
      return FutureBuilder<File>(
        future: ImageService.resolve(account!.imagePath!),
        builder: (context, snap) {
          if (snap.hasData && snap.data!.existsSync()) {
            return StoredImageAvatar(
              snap.data!,
              backgroundColor: color.withValues(alpha: 0.1),
            );
          }
          return defaultAvatar();
        },
      );
    }
    return defaultAvatar();
  }
}
