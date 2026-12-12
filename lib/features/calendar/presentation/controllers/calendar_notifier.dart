import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/debts/presentation/controllers/debt_list_notifier.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_list_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'calendar_notifier.freezed.dart';
part 'calendar_notifier.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// State
// ─────────────────────────────────────────────────────────────────────────────

/// UI state for the spending calendar: the visible month, the selected day and what happened on it.
@freezed
abstract class CalendarState with _$CalendarState {
  const factory({
    /// First day of the month shown in the grid.
    required DateTime focusedMonth,

    /// Date whose transactions and scheduled items are listed below the grid.
    required DateTime selectedDate,

    /// Per-day summaries and totals for [focusedMonth].
    required CalendarMonthData month,

    /// Advanced filter applied to transactions and scheduled items.
    @Default(TransactionFilter()) TransactionFilter filter,

    /// Transactions recorded on [selectedDate], newest first.
    @Default([]) List<TransactionModel> dayTransactions,

    /// Recurring occurrences and debt due dates falling on [selectedDate].
    @Default([]) List<CalendarScheduledItem> dayScheduled,

    /// Whether the underlying transaction stream has not produced data yet.
    @Default(true) bool isLoading,
  }) = _CalendarState;

  const new _();

  /// Whether the grid shows the month containing today.
  bool get isCurrentMonth {
    final now = DateTime.now();
    return focusedMonth.year == now.year && focusedMonth.month == now.month;
  }

  /// Whether [selectedDate] is today.
  bool get isTodaySelected => CalendarAnalyticsService.dateOnly(DateTime.now()) == selectedDate;

  /// Summary of the selected day, or `null` when it lies outside the focused month.
  CalendarDaySummary? get selectedDay {
    final key = todayAsLocalDate(selectedDate);
    return month.days.where((d) => d.date == key).firstOrNull;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Notifier
// ─────────────────────────────────────────────────────────────────────────────

/// Notifier driving the spending calendar.
///
/// Recomputes the month heatmap, the selected day's transactions and its scheduled items whenever the
/// ledger, recurring schedules or debts change.
@riverpod
class CalendarNotifier extends _$CalendarNotifier {
  // Kept as fields so the selection survives reactive rebuilds triggered by watched streams.
  DateTime _month = _firstOfMonth(DateTime.now());
  DateTime _selected = CalendarAnalyticsService.dateOnly(DateTime.now());
  TransactionFilter _filter = const TransactionFilter();

  @override
  CalendarState build() {
    final transactionsAsync = ref.watch(recentTransactionsStreamProvider);
    final recurrings = ref.watch(recurringListProvider).recurrings;
    final debts = ref.watch(debtListProvider).value ?? const [];

    final filtered = CalendarAnalyticsService.filterTransactions(
      transactionsAsync.value ?? const [],
      accountIds: _filter.accountIds,
      categoryIds: _filter.categoryIds,
      types: _filter.types,
      allocations: _filter.allocations,
    );

    final monthEnd = DateTime(_month.year, _month.month + 1, 0);
    final scheduled = CalendarAnalyticsService.projectScheduled(
      recurrings: recurrings,
      debts: debts,
      start: _month,
      end: monthEnd,
      accountIds: _filter.accountIds,
      categoryIds: _filter.categoryIds,
      types: _filter.types,
      allocations: _filter.allocations,
    );

    final month = CalendarAnalyticsService.buildMonth(
      transactions: filtered,
      scheduled: scheduled,
      month: _month,
      today: DateTime.now(),
    );

    final selectedKey = todayAsLocalDate(_selected);
    final dayTransactions = filtered.where((tx) => tx.transactionDate.startsWith(selectedKey)).toList()
      ..sort((a, b) => b.transactionDate.compareTo(a.transactionDate));

    return CalendarState(
      focusedMonth: _month,
      selectedDate: _selected,
      month: month,
      filter: _filter,
      dayTransactions: dayTransactions,
      dayScheduled: scheduled.where((s) => s.date == selectedKey).toList(),
      isLoading: transactionsAsync.isLoading && !transactionsAsync.hasValue,
    );
  }

  /// Selects [date] and moves the grid to its month when needed.
  void selectDate(DateTime date) {
    _selected = CalendarAnalyticsService.dateOnly(date);
    _month = _firstOfMonth(date);
    ref.invalidateSelf();
  }

  /// Shows the previous month.
  void previousMonth() => _showMonth(DateTime(_month.year, _month.month - 1));

  /// Shows the next month, including future months so upcoming schedules can be reviewed.
  void nextMonth() => _showMonth(DateTime(_month.year, _month.month + 1));

  /// Jumps back to the current month with today selected.
  void goToToday() => selectDate(DateTime.now());

  /// Applies the advanced [filter] to transactions and scheduled items.
  void applyFilter(TransactionFilter filter) {
    _filter = filter;
    ref.invalidateSelf();
  }

  /// Moves to [month], selecting today when it is the current month and the 1st otherwise.
  void _showMonth(DateTime month) {
    final now = DateTime.now();
    final isCurrent = month.year == now.year && month.month == now.month;
    selectDate(isCurrent ? now : month);
  }

  static DateTime _firstOfMonth(DateTime date) => DateTime(date.year, date.month);
}
