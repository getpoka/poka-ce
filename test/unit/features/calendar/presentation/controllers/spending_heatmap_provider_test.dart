import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/spending_heatmap_provider.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';

void main() {
  test('builds the yearly heatmap from recent transactions', () async {
    final now = DateTime.now();
    final container = ProviderContainer(
      overrides: [
        recentTransactionsStreamProvider.overrideWith(
          (ref) => Stream.value([
            TransactionModel(
              id: 't1',
              accountId: 'a1',
              type: TransactionType.expense,
              amount: 250,
              transactionDate: '${todayAsLocalDate(now)}T09:00:00',
              createdAt: DateTime.utc(2025),
              updatedAt: DateTime.utc(2025),
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(spendingHeatmapProvider, (_, _) {});

    expect(container.read(spendingHeatmapProvider).totalExpense, 0);
    await Future<void>.delayed(Duration.zero);

    final data = container.read(spendingHeatmapProvider);
    expect(data.totalExpense, 250);
    expect(data.spendingDays, 1);
    expect(data.end, CalendarAnalyticsService.dateOnly(now));
    expect(data.days.last.intensity, CalendarAnalyticsService.maxIntensity);
  });
}
