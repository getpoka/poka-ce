import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';

void main() {
  group('calendar models', () {
    test('CalendarDaySummary defaults to an empty day', () {
      const day = CalendarDaySummary(date: '2025-03-01');
      expect(day.income, 0);
      expect(day.expense, 0);
      expect(day.transactionCount, 0);
      expect(day.intensity, 0);
      expect(day.scheduledCount, 0);
      expect(day.copyWith(expense: 10).expense, 10);
    });

    test('CalendarScheduledItem keeps value equality', () {
      const a = CalendarScheduledItem(
        sourceId: 'r1',
        kind: CalendarScheduledKind.recurring,
        date: '2025-03-01',
        amount: 10,
        type: TransactionType.expense,
        period: RecurringPeriod.monthly,
      );
      const b = CalendarScheduledItem(
        sourceId: 'r1',
        kind: CalendarScheduledKind.recurring,
        date: '2025-03-01',
        amount: 10,
        type: TransactionType.expense,
        period: RecurringPeriod.monthly,
      );
      expect(a, b);
      expect(a.copyWith(kind: CalendarScheduledKind.debt).kind, CalendarScheduledKind.debt);
    });

    test('CalendarMonthData and SpendingHeatmapData hold their totals', () {
      final month = CalendarMonthData(
        month: DateTime(2025, 3),
        days: const [],
        totalIncome: 1,
        totalExpense: 2,
        averageDailyExpense: 3,
        spendingDays: 4,
      );
      expect(month.totalExpense, 2);
      expect(month.spendingDays, 4);

      final year = SpendingHeatmapData(
        start: DateTime(2024, 3, 11),
        end: DateTime(2025, 3, 12),
        days: const [],
        totalExpense: 5,
        spendingDays: 6,
      );
      expect(year.totalExpense, 5);
      expect(year.copyWith(spendingDays: 7).spendingDays, 7);
    });
  });
}
