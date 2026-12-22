/// Date boundaries of the cycle a budget is currently in.
library;

import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/budgets/domain/budget_model.dart';

/// Returns the first and last second of the [budget] cycle that contains [now],
/// both as wall-clock `'YYYY-MM-DDTHH:mm:ss'` strings.
({String start, String end}) budgetPeriodWindow(BudgetModel budget, DateTime now) {
  switch (budget.period) {
    case BudgetPeriod.monthly:
      final resetDay = budget.resetDay ?? 1;
      final thisReset = _resetDate(now.year, now.month, resetDay);
      final hasReset = now.day >= thisReset.day;
      final start = hasReset ? thisReset : _resetDate(now.year, now.month - 1, resetDay);
      final next = hasReset ? _resetDate(now.year, now.month + 1, resetDay) : thisReset;
      return _window(start, next);
    case BudgetPeriod.weekly:
      final monday = now.day - (now.weekday - 1);
      return _window(DateTime(now.year, now.month, monday), DateTime(now.year, now.month, monday + 7));
    case BudgetPeriod.yearly:
      return _window(DateTime(now.year), DateTime(now.year + 1));
    case BudgetPeriod.custom:
      final start = budget.startDate;
      final end = budget.endDate;
      return (
        start: start.contains('T') ? start : '${start}T00:00:00',
        end: end == null ? '${now.year + 10}-12-31T23:59:59' : (end.contains('T') ? end : '${end}T23:59:59'),
      );
  }
}

/// The reset date in the given month, or its last day when the month is shorter.
DateTime _resetDate(int year, int month, int resetDay) {
  final lastDay = DateTime(year, month + 1, 0).day;
  return DateTime(year, month, resetDay.clamp(1, lastDay));
}

/// Covers [start] up to the last second before [next].
({String start, String end}) _window(DateTime start, DateTime next) {
  final lastDay = DateTime(next.year, next.month, next.day - 1, 23, 59, 59);
  return (start: formatAsLocalDateTime(start), end: formatAsLocalDateTime(lastDay));
}
