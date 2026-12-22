import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/budgets/domain/budget_model.dart';
import 'package:poka_ce/features/budgets/domain/budget_period_window.dart';

void main() {
  BudgetModel budget(BudgetPeriod period, {int? resetDay, String start = '2026-01-05', String? end}) => BudgetModel(
    id: 'b',
    name: 'b',
    amount: 1,
    period: period,
    startDate: start,
    endDate: end,
    resetDay: resetDay,
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );

  (String, String) window(BudgetModel b, DateTime now) {
    final w = budgetPeriodWindow(b, now);
    return (w.start, w.end);
  }

  test('monthly periods follow the reset day', () {
    final b = budget(BudgetPeriod.monthly, resetDay: 25);
    expect(window(b, DateTime(2026, 3, 24, 23, 59)), ('2026-02-25T00:00:00', '2026-03-24T23:59:59'));
    expect(window(b, DateTime(2026, 3, 25)), ('2026-03-25T00:00:00', '2026-04-24T23:59:59'));
    expect(window(b, DateTime(2026, 1, 3)), ('2025-12-25T00:00:00', '2026-01-24T23:59:59'));
    expect(window(budget(BudgetPeriod.monthly), DateTime(2026, 12, 9)), ('2026-12-01T00:00:00', '2026-12-31T23:59:59'));
  });

  test('reset day 31 uses the last day of shorter months', () {
    final b = budget(BudgetPeriod.monthly, resetDay: 31);
    expect(window(b, DateTime(2026, 3, 1)), ('2026-02-28T00:00:00', '2026-03-30T23:59:59'));
    expect(window(b, DateTime(2026, 2, 28)), ('2026-02-28T00:00:00', '2026-03-30T23:59:59'));
    expect(window(b, DateTime(2028, 2, 28)), ('2028-01-31T00:00:00', '2028-02-28T23:59:59'));
  });

  test('every day of four years belongs to exactly one period', () {
    for (final resetDay in [1, 15, 28, 29, 30, 31]) {
      final b = budget(BudgetPeriod.monthly, resetDay: resetDay);
      for (var i = 0; i < 1461; i++) {
        final day = DateTime(2025, 1, 1 + i, 12);
        final w = budgetPeriodWindow(b, day);
        final start = DateTime.parse(w.start);
        final end = DateTime.parse(w.end);
        expect(!day.isBefore(start) && !day.isAfter(end), isTrue, reason: '$resetDay $day');
        final next = budgetPeriodWindow(b, DateTime(end.year, end.month, end.day + 1, 12));
        expect(DateTime.parse(next.start), DateTime(end.year, end.month, end.day + 1), reason: '$resetDay $day');
      }
    }
  });

  test('weekly, yearly and custom periods', () {
    expect(window(budget(BudgetPeriod.weekly), DateTime(2026, 11, 1, 9)), (
      '2026-10-26T00:00:00',
      '2026-11-01T23:59:59',
    ));
    expect(window(budget(BudgetPeriod.yearly), DateTime(2026, 6)), ('2026-01-01T00:00:00', '2026-12-31T23:59:59'));
    expect(window(budget(BudgetPeriod.custom, end: '2026-02-05'), DateTime(2026)), (
      '2026-01-05T00:00:00',
      '2026-02-05T23:59:59',
    ));
    expect(window(budget(BudgetPeriod.custom), DateTime(2026)).$2, '2036-12-31T23:59:59');
  });
}
