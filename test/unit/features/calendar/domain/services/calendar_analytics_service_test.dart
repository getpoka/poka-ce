import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';

TransactionModel tx(
  String id,
  String date,
  int amount, {
  TransactionType type = TransactionType.expense,
  String accountId = 'a1',
  String? destinationAccountId,
  String? categoryId,
  TransactionAllocation? allocation,
}) => TransactionModel(
  id: id,
  accountId: accountId,
  destinationAccountId: destinationAccountId,
  type: type,
  amount: amount,
  transactionDate: '${date}T10:00:00',
  createdAt: DateTime.utc(2025),
  updatedAt: DateTime.utc(2025),
  items: [
    if (categoryId != null || allocation != null)
      TransactionItemModel(
        id: 'i_$id',
        transactionId: id,
        amount: amount,
        categoryId: categoryId,
        allocation: allocation,
        createdAt: DateTime.utc(2025),
        updatedAt: DateTime.utc(2025),
      ),
  ],
);

RecurringTransactionModel recurring(
  String id, {
  required String nextDate,
  RecurringPeriod period = RecurringPeriod.monthly,
  TransactionType type = TransactionType.expense,
  bool isActive = true,
  String accountId = 'a1',
  String? categoryId,
  TransactionAllocation? allocation,
}) => RecurringTransactionModel(
  id: id,
  accountId: accountId,
  type: type,
  amount: 1000,
  period: period,
  nextDate: nextDate,
  createdAt: DateTime.utc(2025),
  updatedAt: DateTime.utc(2025),
  isActive: isActive,
  categoryId: categoryId,
  allocation: allocation,
  note: 'Rent',
);

DebtModel debt(
  String id, {
  String? dueDate,
  DebtType type = DebtType.debt,
  DebtStatus status = DebtStatus.active,
  int remaining = 500,
}) => DebtModel(
  id: id,
  personName: 'Budi',
  type: type,
  amount: 1000,
  remainingAmount: remaining,
  status: status,
  dueDate: dueDate,
  createdAt: DateTime.utc(2025),
  updatedAt: DateTime.utc(2025),
);

void main() {
  group('date helpers', () {
    test('dateOnly strips the time', () {
      expect(CalendarAnalyticsService.dateOnly(DateTime(2025, 3, 4, 15, 30)), DateTime(2025, 3, 4));
    });

    test('startOfWeek returns Monday', () {
      expect(CalendarAnalyticsService.startOfWeek(DateTime(2025, 3, 9)), DateTime(2025, 3, 3)); // Sunday
      expect(CalendarAnalyticsService.startOfWeek(DateTime(2025, 3, 3)), DateTime(2025, 3, 3)); // Monday
    });

    test('leadingBlankDays counts days before the 1st in a Monday-first grid', () {
      expect(CalendarAnalyticsService.leadingBlankDays(DateTime(2025, 9)), 0); // Mon 1 Sep 2025
      expect(CalendarAnalyticsService.leadingBlankDays(DateTime(2025, 6)), 6); // Sun 1 Jun 2025
    });

    test('daysInMonth handles leap years', () {
      expect(CalendarAnalyticsService.daysInMonth(DateTime(2024, 2)), 29);
      expect(CalendarAnalyticsService.daysInMonth(DateTime(2025, 2)), 28);
      expect(CalendarAnalyticsService.daysInMonth(DateTime(2025, 12)), 31);
    });

    test('parseDate accepts LocalDate and LocalDateTime strings', () {
      expect(CalendarAnalyticsService.parseDate('2025-03-04'), DateTime(2025, 3, 4));
      expect(CalendarAnalyticsService.parseDate('2025-03-04T23:59:00'), DateTime(2025, 3, 4));
    });
  });

  group('intensityOf', () {
    test('is zero without spending', () {
      expect(CalendarAnalyticsService.intensityOf(0, 100), 0);
      expect(CalendarAnalyticsService.intensityOf(10, 0), 0);
    });

    test('scales from 1 to max', () {
      expect(CalendarAnalyticsService.intensityOf(1, 10000), 1);
      expect(CalendarAnalyticsService.intensityOf(100, 100), CalendarAnalyticsService.maxIntensity);
      expect(CalendarAnalyticsService.intensityOf(200, 100), CalendarAnalyticsService.maxIntensity);
      expect(CalendarAnalyticsService.intensityOf(25, 100), 2);
    });
  });

  group('filterTransactions', () {
    final list = [
      tx('1', '2025-03-01', 100, categoryId: 'food', allocation: TransactionAllocation.need),
      tx('2', '2025-03-01', 200, type: TransactionType.income, accountId: 'a2'),
      tx('3', '2025-03-02', 300, type: TransactionType.transfer, destinationAccountId: 'a3'),
    ];

    test('returns everything without criteria', () {
      expect(CalendarAnalyticsService.filterTransactions(list), list);
    });

    test('filters by type, account, category and allocation', () {
      expect(CalendarAnalyticsService.filterTransactions(list, types: {TransactionType.income}).map((e) => e.id), [
        '2',
      ]);
      expect(CalendarAnalyticsService.filterTransactions(list, accountIds: {'a3'}).map((e) => e.id), ['3']);
      expect(CalendarAnalyticsService.filterTransactions(list, categoryIds: {'food'}).map((e) => e.id), ['1']);
      expect(
        CalendarAnalyticsService.filterTransactions(list, allocations: {TransactionAllocation.need}).map((e) => e.id),
        ['1'],
      );
    });
  });

  group('projectScheduled', () {
    final start = DateTime(2025, 3);
    final end = DateTime(2025, 3, 31);

    test('projects recurring occurrences inside the window', () {
      final items = CalendarAnalyticsService.projectScheduled(
        recurrings: [recurring('r1', nextDate: '2025-03-03', period: RecurringPeriod.weekly)],
        debts: const [],
        start: start,
        end: end,
      );
      expect(items.map((e) => e.date), ['2025-03-03', '2025-03-10', '2025-03-17', '2025-03-24', '2025-03-31']);
      expect(items.first.kind, CalendarScheduledKind.recurring);
      expect(items.first.title, 'Rent');
      expect(items.first.period, RecurringPeriod.weekly);
    });

    test('starts from an earlier nextDate and skips paused schedules', () {
      final items = CalendarAnalyticsService.projectScheduled(
        recurrings: [
          recurring('r1', nextDate: '2025-01-15'),
          recurring('r2', nextDate: '2025-03-05', isActive: false),
        ],
        debts: const [],
        start: start,
        end: end,
      );
      expect(items.map((e) => e.date), ['2025-03-15']);
    });

    test('applies recurring filters', () {
      final recurrings = [
        recurring('r1', nextDate: '2025-03-05', categoryId: 'rent', allocation: TransactionAllocation.need),
        recurring('r2', nextDate: '2025-03-06', type: TransactionType.income, accountId: 'a2'),
      ];
      List<String> ids({
        Set<String> accountIds = const {},
        Set<String> categoryIds = const {},
        Set<TransactionType> types = const {},
        Set<TransactionAllocation> allocations = const {},
      }) => CalendarAnalyticsService.projectScheduled(
        recurrings: recurrings,
        debts: const [],
        start: start,
        end: end,
        accountIds: accountIds,
        categoryIds: categoryIds,
        types: types,
        allocations: allocations,
      ).map((e) => e.sourceId).toList();

      expect(ids(types: {TransactionType.income}), ['r2']);
      expect(ids(accountIds: {'a2'}), ['r2']);
      expect(ids(categoryIds: {'rent'}), ['r1']);
      expect(ids(allocations: {TransactionAllocation.need}), ['r1']);
    });

    test('includes active debt due dates with the right direction', () {
      final items = CalendarAnalyticsService.projectScheduled(
        recurrings: const [],
        debts: [
          debt('d1', dueDate: '2025-03-20'),
          debt('d2', dueDate: '2025-03-21', type: DebtType.loan),
          debt('d3', dueDate: '2025-03-22', status: DebtStatus.paid),
          debt('d4', dueDate: '2025-03-23', remaining: 0),
          debt('d5'),
          debt('d6', dueDate: '2025-04-01'),
        ],
        start: start,
        end: end,
      );
      expect(items.map((e) => e.sourceId), ['d1', 'd2']);
      expect(items[0].type, TransactionType.expense);
      expect(items[1].type, TransactionType.income);
      expect(items[0].amount, 500);
      expect(items[0].title, 'Budi');
    });

    test('hides debts when account, category or allocation filters are active', () {
      final debts = [debt('d1', dueDate: '2025-03-20')];
      expect(
        CalendarAnalyticsService.projectScheduled(
          recurrings: const [],
          debts: debts,
          start: start,
          end: end,
          accountIds: {'a1'},
        ),
        isEmpty,
      );
      expect(
        CalendarAnalyticsService.projectScheduled(
          recurrings: const [],
          debts: debts,
          start: start,
          end: end,
          types: {TransactionType.income},
        ),
        isEmpty,
      );
    });

    test('sorts by date then larger amount first', () {
      final items = CalendarAnalyticsService.projectScheduled(
        recurrings: [recurring('r1', nextDate: '2025-03-20')],
        debts: [
          debt('d1', dueDate: '2025-03-20', remaining: 5000),
          debt('d2', dueDate: '2025-03-01'),
        ],
        start: start,
        end: end,
      );
      expect(items.map((e) => e.sourceId), ['d2', 'd1', 'r1']);
    });
  });

  group('buildMonth', () {
    test('aggregates per day and computes intensity and totals', () {
      final month = CalendarAnalyticsService.buildMonth(
        transactions: [
          tx('1', '2025-03-01', 100),
          tx('2', '2025-03-01', 300),
          tx('3', '2025-03-02', 50, type: TransactionType.income),
          tx('4', '2025-03-03', 25),
          tx('5', '2025-02-28', 999),
        ],
        scheduled: const [
          CalendarScheduledItem(
            sourceId: 'r1',
            kind: CalendarScheduledKind.recurring,
            date: '2025-03-05',
            amount: 10,
            type: TransactionType.expense,
          ),
          CalendarScheduledItem(
            sourceId: 'r2',
            kind: CalendarScheduledKind.recurring,
            date: '2025-04-05',
            amount: 10,
            type: TransactionType.expense,
          ),
        ],
        month: DateTime(2025, 3, 15),
        today: DateTime(2025, 4, 2),
      );

      expect(month.month, DateTime(2025, 3));
      expect(month.days, hasLength(31));
      expect(month.days.first.date, '2025-03-01');
      expect(month.days[0].expense, 400);
      expect(month.days[0].transactionCount, 2);
      expect(month.days[0].intensity, CalendarAnalyticsService.maxIntensity);
      expect(month.days[1].income, 50);
      expect(month.days[1].intensity, 0);
      expect(month.days[2].intensity, 1);
      expect(month.days[4].scheduledCount, 1);
      expect(month.totalExpense, 425);
      expect(month.totalIncome, 50);
      expect(month.spendingDays, 2);
      expect(month.averageDailyExpense, (425 / 31).round());
    });

    test('averages over elapsed days for the current month and zero for future months', () {
      final current = CalendarAnalyticsService.buildMonth(
        transactions: [tx('1', '2025-03-01', 1000)],
        scheduled: const [],
        month: DateTime(2025, 3),
        today: DateTime(2025, 3, 10),
      );
      expect(current.averageDailyExpense, 100);

      final future = CalendarAnalyticsService.buildMonth(
        transactions: const [],
        scheduled: const [],
        month: DateTime(2025, 5),
        today: DateTime(2025, 3, 10),
      );
      expect(future.averageDailyExpense, 0);
      expect(future.days, hasLength(31));
    });
  });

  group('buildYear', () {
    test('covers 53 Monday-first weeks ending today', () {
      final today = DateTime(2025, 3, 12); // Wednesday
      final data = CalendarAnalyticsService.buildYear([
        tx('1', '2025-03-12', 100),
        tx('2', '2025-03-11', 400),
        tx('3', '2025-03-10', 50, type: TransactionType.income),
        tx('4', '2023-01-01', 999),
        tx('5', '2025-03-13', 999),
      ], today);

      expect(data.start.weekday, DateTime.monday);
      expect(data.end, DateTime(2025, 3, 12));
      expect(data.days.first.date, '2024-03-11');
      expect(data.days.last.date, '2025-03-12');
      expect(data.days.length, 52 * 7 + 3);
      expect(data.totalExpense, 500);
      expect(data.spendingDays, 2);
      expect(data.days.last.intensity, 2);
      expect(data.days[data.days.length - 2].intensity, CalendarAnalyticsService.maxIntensity);
    });
  });
}
