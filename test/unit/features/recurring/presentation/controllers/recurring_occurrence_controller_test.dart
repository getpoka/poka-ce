import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/recurring/domain/i_recurring_repository.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_occurrence_controller.dart';
import 'package:poka_ce/features/transactions/domain/i_transaction_repository.dart';

class _MockTransactions extends Mock implements ITransactionRepository {}

/// Keeps one schedule in memory.
class _Schedules extends Mock implements IRecurringRepository {
  new(this.current);
  RecurringTransactionModel current;
  int updates = 0;

  @override
  Future<Result<RecurringTransactionModel, Failure>> getRecurringById(String id) async => Success(current);

  @override
  Future<Result<void, Failure>> updateRecurring(RecurringTransactionModel model) async {
    await Future<void>.delayed(Duration.zero);
    current = model;
    updates++;
    return const Success(null);
  }
}

class _List extends RecurringListNotifier {
  int refreshes = 0;
  @override
  RecurringListState build() => const RecurringListState();
  @override
  Future<void> refresh() async => refreshes++;
}

void main() {
  test('runs taps one after another and refreshes the list', () async {
    final shown = RecurringTransactionModel(
      id: 'r1',
      accountId: 'a1',
      type: TransactionType.expense,
      amount: 100,
      period: RecurringPeriod.monthly,
      nextDate: '2026-12-25',
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
    final schedules = _Schedules(shown);
    final transactions = _MockTransactions();
    when(() => transactions.watchTransactions(recurringIds: any(named: 'recurringIds')))
        .thenAnswer((_) => Stream.value(const Success([])));
    final container = ProviderContainer(
      overrides: [
        recurringRepositoryProvider.overrideWithValue(schedules),
        transactionRepositoryProvider.overrideWithValue(transactions),
        recurringListProvider.overrideWith(_List.new),
      ],
    );
    addTearDown(container.dispose);
    final controller = container.read(recurringOccurrenceControllerProvider);

    final results = await Future.wait([controller.skip(shown), controller.skip(shown)]);
    expect(results.map((r) => (r as Success<bool, Failure>).value), [true, false]);
    expect(schedules.updates, 1);
    expect(await controller.nextDateOf(shown), '2027-01-25');
    expect((container.read(recurringListProvider.notifier) as _List).refreshes, 2);

    await controller.undoSkip(shown, skippedTo: '2027-01-25');
    expect(schedules.current.nextDate, '2026-12-25');
  });
}
