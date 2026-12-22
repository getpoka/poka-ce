import 'dart:math';

import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_processor_service.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';

/// Pure static calculation service behind the spending calendar and the yearly heatmap.
///
/// Has no Flutter or state dependencies, so every method is deterministic for a given `today`.
class CalendarAnalyticsService {
  const new _();

  /// Highest heat level a day can reach.
  static const int maxIntensity = 4;

  /// Number of week columns shown by the yearly heatmap.
  static const int heatmapWeeks = 53;

  /// Upper bound on projected occurrences per schedule, guarding against runaway loops.
  static const int _maxOccurrences = 400;

  /// Strips the time-of-day from [date].
  static DateTime dateOnly(DateTime date) => DateTime(date.year, date.month, date.day);

  /// Returns the Monday that starts the week containing [date].
  static DateTime startOfWeek(DateTime date) {
    final d = dateOnly(date);
    return d.subtract(Duration(days: d.weekday - 1));
  }

  /// Number of empty cells before day 1 of [month] in a Monday-first week grid.
  static int leadingBlankDays(DateTime month) => DateTime(month.year, month.month).weekday - 1;

  /// Number of days in [month].
  static int daysInMonth(DateTime month) => DateTime(month.year, month.month + 1, 0).day;

  /// Parses a LocalDate (`YYYY-MM-DD`) or LocalDateTime (`YYYY-MM-DDTHH:mm:ss`) string into a date.
  static DateTime parseDate(String value) {
    final datePart = value.length >= 10 ? value.substring(0, 10) : value;
    final parts = datePart.split('-');
    return DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));
  }

  /// Maps a day's [expense] to a heat level (0–[maxIntensity]) relative to [maxExpense].
  ///
  /// A square-root curve keeps ordinary days visible when one unusually large expense dominates the range.
  static int intensityOf(int expense, int maxExpense) {
    if (expense <= 0 || maxExpense <= 0) return 0;
    final ratio = min(expense / maxExpense, 1);
    return (sqrt(ratio) * maxIntensity).ceil().clamp(1, maxIntensity);
  }

  /// Keeps the transactions that match every non-empty criterion.
  ///
  /// Accounts match on either the source or the transfer destination; categories and allocations
  /// match when any split item carries them.
  static List<TransactionModel> filterTransactions(
    List<TransactionModel> transactions, {
    Set<String> accountIds = const {},
    Set<String> categoryIds = const {},
    Set<TransactionType> types = const {},
    Set<TransactionAllocation> allocations = const {},
  }) {
    if (accountIds.isEmpty && categoryIds.isEmpty && types.isEmpty && allocations.isEmpty) return transactions;
    return transactions.where((tx) {
      if (types.isNotEmpty && !types.contains(tx.type)) return false;
      if (accountIds.isNotEmpty &&
          !accountIds.contains(tx.accountId) &&
          !accountIds.contains(tx.destinationAccountId)) {
        return false;
      }
      if (categoryIds.isNotEmpty && !tx.items.any((i) => categoryIds.contains(i.categoryId))) return false;
      if (allocations.isNotEmpty && !tx.items.any((i) => allocations.contains(i.allocation))) return false;
      return true;
    }).toList();
  }

  /// Projects active recurring schedules and debt due dates onto the dates between [start] and [end] (inclusive).
  ///
  /// Recurring occurrences follow the same date arithmetic as the recurring processor. Debts only carry a
  /// single due date and no account, category or allocation, so they are left out whenever one of those
  /// filters is active.
  static List<CalendarScheduledItem> projectScheduled({
    required List<RecurringTransactionModel> recurrings,
    required List<DebtModel> debts,
    required DateTime start,
    required DateTime end,
    Set<String> accountIds = const {},
    Set<String> categoryIds = const {},
    Set<TransactionType> types = const {},
    Set<TransactionAllocation> allocations = const {},
  }) {
    final startKey = todayAsLocalDate(start);
    final endKey = todayAsLocalDate(end);
    final items = <CalendarScheduledItem>[];

    for (final recurring in recurrings) {
      if (!recurring.isActive) continue;
      if (types.isNotEmpty && !types.contains(recurring.type)) continue;
      if (accountIds.isNotEmpty &&
          !accountIds.contains(recurring.accountId) &&
          !accountIds.contains(recurring.destinationAccountId)) {
        continue;
      }
      if (categoryIds.isNotEmpty && !categoryIds.contains(recurring.categoryId)) continue;
      if (allocations.isNotEmpty && !allocations.contains(recurring.allocation)) continue;

      var occurrence = todayAsLocalDate(parseDate(recurring.nextDate));
      final anchorDay = parseDate(occurrence).day;
      for (var i = 0; i < _maxOccurrences && occurrence.compareTo(endKey) <= 0; i++) {
        if (occurrence.compareTo(startKey) >= 0) {
          items.add(
            CalendarScheduledItem(
              sourceId: recurring.id,
              kind: CalendarScheduledKind.recurring,
              date: occurrence,
              amount: recurring.amount,
              type: recurring.type,
              categoryId: recurring.categoryId,
              title: recurring.note,
              period: recurring.period,
            ),
          );
        }
        occurrence = RecurringProcessorService.advance(occurrence, recurring.period, anchorDay: anchorDay);
      }
    }

    final debtFiltersActive = accountIds.isNotEmpty || categoryIds.isNotEmpty || allocations.isNotEmpty;
    if (!debtFiltersActive) {
      for (final debt in debts) {
        final dueDate = debt.dueDate;
        if (debt.status != DebtStatus.active || debt.remainingAmount <= 0 || dueDate == null) continue;
        // Paying a debt moves money out; collecting a loan brings it in.
        final type = debt.type == DebtType.debt ? TransactionType.expense : TransactionType.income;
        if (types.isNotEmpty && !types.contains(type)) continue;
        final dueKey = todayAsLocalDate(parseDate(dueDate));
        if (dueKey.compareTo(startKey) < 0 || dueKey.compareTo(endKey) > 0) continue;
        items.add(
          CalendarScheduledItem(
            sourceId: debt.id,
            kind: CalendarScheduledKind.debt,
            date: dueKey,
            amount: debt.remainingAmount,
            type: type,
            title: debt.personName,
            debtType: debt.type,
          ),
        );
      }
    }

    items.sort((a, b) {
      final byDate = a.date.compareTo(b.date);
      return byDate != 0 ? byDate : b.amount.compareTo(a.amount);
    });
    return items;
  }

  /// Aggregates [transactions] and [scheduled] items into per-day summaries for [month].
  ///
  /// The daily average divides the month's expense by the days elapsed as of [today]: the full month
  /// for past months, today's day-of-month for the current month, and zero for future months.
  static CalendarMonthData buildMonth({
    required List<TransactionModel> transactions,
    required List<CalendarScheduledItem> scheduled,
    required DateTime month,
    required DateTime today,
  }) {
    final first = DateTime(month.year, month.month);
    final dayCount = daysInMonth(first);
    final monthPrefix = todayAsLocalDate(first).substring(0, 8);

    final income = <String, int>{};
    final expense = <String, int>{};
    final counts = <String, int>{};
    for (final tx in transactions) {
      if (!tx.transactionDate.startsWith(monthPrefix)) continue;
      final key = tx.transactionDate.substring(0, 10);
      counts[key] = (counts[key] ?? 0) + 1;
      if (tx.type == TransactionType.income) income[key] = (income[key] ?? 0) + tx.amount;
      if (tx.type == TransactionType.expense) expense[key] = (expense[key] ?? 0) + tx.amount;
    }

    final scheduledCounts = <String, int>{};
    for (final item in scheduled) {
      if (!item.date.startsWith(monthPrefix)) continue;
      scheduledCounts[item.date] = (scheduledCounts[item.date] ?? 0) + 1;
    }

    final maxExpense = expense.values.fold<int>(0, max);
    final days = List<CalendarDaySummary>.generate(dayCount, (i) {
      final key = todayAsLocalDate(DateTime(first.year, first.month, i + 1));
      final dayExpense = expense[key] ?? 0;
      return CalendarDaySummary(
        date: key,
        income: income[key] ?? 0,
        expense: dayExpense,
        transactionCount: counts[key] ?? 0,
        intensity: intensityOf(dayExpense, maxExpense),
        scheduledCount: scheduledCounts[key] ?? 0,
      );
    });

    final totalExpense = expense.values.fold<int>(0, (a, b) => a + b);
    final todayDate = dateOnly(today);
    final elapsedDays = switch (first.compareTo(DateTime(todayDate.year, todayDate.month))) {
      < 0 => dayCount,
      0 => todayDate.day,
      _ => 0,
    };

    return CalendarMonthData(
      month: first,
      days: days,
      totalIncome: income.values.fold<int>(0, (a, b) => a + b),
      totalExpense: totalExpense,
      averageDailyExpense: elapsedDays > 0 ? (totalExpense / elapsedDays).round() : 0,
      spendingDays: expense.values.where((v) => v > 0).length,
    );
  }

  /// Builds the rolling [heatmapWeeks]-week expense heatmap ending on [today].
  ///
  /// The grid starts on a Monday so every column is one full week.
  static SpendingHeatmapData buildYear(List<TransactionModel> transactions, DateTime today) {
    final end = dateOnly(today);
    final start = startOfWeek(end).subtract(const Duration(days: (heatmapWeeks - 1) * 7));
    final startKey = todayAsLocalDate(start);
    final endKey = todayAsLocalDate(end);

    final expense = <String, int>{};
    final counts = <String, int>{};
    for (final tx in transactions) {
      final key = tx.transactionDate.length >= 10 ? tx.transactionDate.substring(0, 10) : tx.transactionDate;
      if (key.compareTo(startKey) < 0 || key.compareTo(endKey) > 0) continue;
      counts[key] = (counts[key] ?? 0) + 1;
      if (tx.type == TransactionType.expense) expense[key] = (expense[key] ?? 0) + tx.amount;
    }

    final maxExpense = expense.values.fold<int>(0, max);
    final days = <CalendarDaySummary>[];
    for (var d = start; !d.isAfter(end); d = DateTime(d.year, d.month, d.day + 1)) {
      final key = todayAsLocalDate(d);
      final dayExpense = expense[key] ?? 0;
      days.add(
        CalendarDaySummary(
          date: key,
          expense: dayExpense,
          transactionCount: counts[key] ?? 0,
          intensity: intensityOf(dayExpense, maxExpense),
        ),
      );
    }

    return SpendingHeatmapData(
      start: start,
      end: end,
      days: days,
      totalExpense: expense.values.fold<int>(0, (a, b) => a + b),
      spendingDays: expense.values.where((v) => v > 0).length,
    );
  }
}
