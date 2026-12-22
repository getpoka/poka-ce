import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/reports/domain/services/report_analytics_service.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';

void main() {
  group('ReportModels', () {
    test('ReportSummary calculates net and rate', () {
      const summary = ReportSummary(totalIncome: 1000, totalExpense: 400);
      expect(summary.netCashflow, 600);
      expect(summary.savingsRatePct, 60);
      expect(summary.isOnTrack, true);
    });

    test('ReportSummary edge cases', () {
      const summaryZero = ReportSummary(totalIncome: 0, totalExpense: 100);
      expect(summaryZero.savingsRatePct, 0);

      const summaryHigh = ReportSummary(totalIncome: 100, totalExpense: 0);
      expect(summaryHigh.savingsRatePct, 100);
    });

    test('ReportBudgetAllocation calculates ratios', () {
      const alloc = ReportBudgetAllocation(need: 50, want: 30, saving: 20);
      expect(alloc.total, 100);
      expect(alloc.needRatio, 0.5);
      expect(alloc.wantRatio, 0.3);
      expect(alloc.savingRatio, 0.2);
    });

    test('ReportBudgetAllocation zero ratios', () {
      const alloc = ReportBudgetAllocation();
      expect(alloc.total, 0);
      expect(alloc.needRatio, 0);
      expect(alloc.wantRatio, 0);
      expect(alloc.savingRatio, 0);
    });

    test('ReportData empty data has zero summary', () {
      const empty = ReportData();
      expect(empty.summary.totalIncome, 0);
      expect(empty.summary.transactionCount, 0);
      expect(empty.expenseCategoryItems, isEmpty);

      const notEmpty = ReportData(summary: ReportSummary(totalIncome: 100));
      expect(notEmpty.summary.totalIncome, 100);
    });
  });

  group('ReportAnalyticsService', () {
    final now = DateTime.now();
    final categories = [
      CategoryModel(id: 'c1', name: 'Food', type: CategoryType.expense, color: '#f00', createdAt: now, updatedAt: now),
      CategoryModel(id: 'c2', name: 'Rent', type: CategoryType.expense, color: '#0f0', createdAt: now, updatedAt: now),
    ];

    TransactionModel createTx(
      DateTime date,
      TransactionType type,
      int amount, {
      String? categoryId,
      TransactionAllocation? allocation,
    }) {
      return TransactionModel(
        id: 'tx_${date.millisecondsSinceEpoch}',
        accountId: 'a1',
        type: type,
        amount: amount,
        transactionDate: formatAsLocalDateTime(date),
        createdAt: date,
        updatedAt: date,
        items: [
          TransactionItemModel(
            id: 'item1',
            transactionId: 'tx_${date.millisecondsSinceEpoch}',
            categoryId: categoryId,
            allocation: allocation,
            amount: amount,
            createdAt: date,
            updatedAt: date,
          ),
        ],
      );
    }

    test('calculate thisMonth', () {
      final txs = [
        createTx(now, TransactionType.income, 1000),
        createTx(now, TransactionType.expense, 300, categoryId: 'c1', allocation: TransactionAllocation.need),
        createTx(now, TransactionType.expense, 200, categoryId: 'unknown', allocation: TransactionAllocation.want),
        createTx(now, TransactionType.transfer, 500),
      ];

      final data = ReportAnalyticsService.calculate(txs, categories, ReportPeriod.thisMonth);

      expect(data.summary.totalIncome, 1000.0);
      expect(data.summary.totalExpense, 500.0);
      expect(data.summary.netCashflow, 500.0);
      expect(data.summary.savingsRatePct, 50);

      expect(data.expenseCategoryItems.length, 2);
      // sorted by amount descending
      expect(data.expenseCategoryItems[0].amount, 300.0);
      expect(data.expenseCategoryItems[0].name, 'Food');
      expect(data.expenseCategoryItems[0].categoryId, 'c1');

      expect(data.expenseCategoryItems[1].amount, 200.0);
      expect(data.expenseCategoryItems[1].categoryId, 'unknown');

      expect(data.budgetAllocation.need, 300.0);
      expect(data.budgetAllocation.want, 200.0);

      expect(data.trendPoints.length, 4); // 4 weeks
    });

    test('calculate last3Months', () {
      final txs = [
        createTx(DateTime(now.year, now.month, 15), TransactionType.income, 1000),
        createTx(DateTime(now.year, now.month - 1, 15), TransactionType.expense, 400),
        createTx(DateTime(now.year, now.month - 2, 15), TransactionType.expense, 300),
      ];

      final data = ReportAnalyticsService.calculate(txs, categories, ReportPeriod.last3Months);

      expect(data.summary.totalIncome, 1000.0);
      expect(data.summary.totalExpense, 700.0);

      expect(data.trendPoints.length, 3); // 3 months
    });

    test('calculate last6Months', () {
      final txs = [createTx(DateTime(now.year, now.month, 15), TransactionType.income, 1000)];
      final data = ReportAnalyticsService.calculate(txs, categories, ReportPeriod.last6Months);
      expect(data.trendPoints.length, 6);
    });
  });

  group('period boundaries', () {
    TransactionModel spend(String date, int amount) => TransactionModel(
      id: date,
      accountId: 'a',
      type: TransactionType.expense,
      amount: amount,
      transactionDate: date,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    test('December is compared with November only', () {
      final data = ReportAnalyticsService.calculate(
        [
          spend('2026-10-31T12:00:00', 1),
          spend('2026-11-01T00:00:00', 10),
          spend('2026-11-30T23:59:59', 100),
          spend('2026-12-01T00:00:00', 1000),
        ],
        const [],
        ReportPeriod.thisMonth,
        currentTime: DateTime(2026, 12, 22),
      );
      expect(data.summary.totalExpense, 1000);
      expect(data.comparison.prevExpense, 110);
    });

    test('March is compared with the whole of February', () {
      final data = ReportAnalyticsService.calculate(
        [spend('2026-01-31T12:00:00', 1), spend('2026-02-01T08:00:00', 10), spend('2026-02-28T20:00:00', 100)],
        const [],
        ReportPeriod.lastMonth,
        currentTime: DateTime(2026, 4, 3),
      );
      expect(data.comparison.prevExpense, 110);
    });

    test('three months are compared with the three before them', () {
      final data = ReportAnalyticsService.calculate(
        [spend('2026-06-30T12:00:00', 1), spend('2026-07-01T00:00:00', 10), spend('2026-09-30T23:00:00', 100)],
        const [],
        ReportPeriod.last3Months,
        currentTime: DateTime(2026, 12, 22),
      );
      expect(data.comparison.prevExpense, 110);
    });

    test('a custom range from the calendar covers its first and last day', () {
      final data = ReportAnalyticsService.calculate(
        [
          spend('2026-03-06T23:59:59', 1),
          spend('2026-03-07T00:00:00', 10),
          spend('2026-03-09T23:59:59', 100),
          spend('2026-03-10T00:00:00', 1000),
          spend('2026-03-12T23:30:00', 10000),
          spend('2026-03-13T00:00:00', 100000),
        ],
        const [],
        ReportPeriod.custom,
        customStart: DateTime.utc(2026, 3, 10),
        customEnd: DateTime.utc(2026, 3, 12),
      );
      expect(data.summary.totalExpense, 11000);
      expect(data.comparison.prevExpense, 110);
    });
  });
}
