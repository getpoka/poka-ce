import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/debts/presentation/controllers/debt_list_notifier.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_list_notifier.dart';

class _FakeRecurringListNotifier extends RecurringListNotifier {
  _FakeRecurringListNotifier(this._recurrings);
  final List<RecurringTransactionModel> _recurrings;

  @override
  RecurringListState build() => RecurringListState(recurrings: _recurrings);
}

class _FakeDebtListNotifier extends DebtList {
  _FakeDebtListNotifier(this._debts);
  final List<DebtModel> _debts;

  @override
  Stream<List<DebtModel>> build() => Stream.value(_debts);
}

TransactionModel _tx(String id, DateTime date, int amount, {TransactionType type = TransactionType.expense}) =>
    TransactionModel(
      id: id,
      accountId: id == 'other' ? 'a2' : 'a1',
      type: type,
      amount: amount,
      transactionDate: '${todayAsLocalDate(date)}T${id == 'late' ? '20' : '08'}:00:00',
      createdAt: DateTime.utc(2025),
      updatedAt: DateTime.utc(2025),
    );

void main() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  ProviderContainer makeContainer({
    List<TransactionModel> transactions = const [],
    List<RecurringTransactionModel> recurrings = const [],
    List<DebtModel> debts = const [],
  }) {
    final container = ProviderContainer(
      overrides: [
        recentTransactionsStreamProvider.overrideWith((ref) => Stream.value(transactions)),
        recurringListProvider.overrideWith(() => _FakeRecurringListNotifier(recurrings)),
        debtListProvider.overrideWith(() => _FakeDebtListNotifier(debts)),
      ],
    );
    container.listen(calendarProvider, (_, _) {});
    addTearDown(container.dispose);
    return container;
  }

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('starts on the current month with today selected', () async {
    final container = makeContainer(transactions: [_tx('early', today, 100), _tx('late', today, 300)]);
    await settle();
    final state = container.read(calendarProvider);

    expect(state.isLoading, isFalse);
    expect(state.focusedMonth, DateTime(today.year, today.month));
    expect(state.selectedDate, today);
    expect(state.isCurrentMonth, isTrue);
    expect(state.isTodaySelected, isTrue);
    expect(state.month.totalExpense, 400);
    expect(state.selectedDay?.expense, 400);
    // Newest transaction first.
    expect(state.dayTransactions.map((t) => t.id), ['late', 'early']);
  });

  test('navigates months and selects the 1st outside the current month', () async {
    final container = makeContainer();
    await settle();
    final notifier = container.read(calendarProvider.notifier);

    notifier.previousMonth();
    var state = container.read(calendarProvider);
    expect(state.focusedMonth, DateTime(today.year, today.month - 1));
    expect(state.selectedDate, DateTime(today.year, today.month - 1));
    expect(state.isCurrentMonth, isFalse);
    expect(state.isTodaySelected, isFalse);

    notifier
      ..nextMonth()
      ..nextMonth();
    state = container.read(calendarProvider);
    expect(state.focusedMonth, DateTime(today.year, today.month + 1));

    notifier.goToToday();
    state = container.read(calendarProvider);
    expect(state.selectedDate, today);
    expect(state.isCurrentMonth, isTrue);
  });

  test('selectDate moves to that month', () async {
    final container = makeContainer();
    await settle();
    container.read(calendarProvider.notifier).selectDate(DateTime(2024, 2, 29, 18));
    final state = container.read(calendarProvider);
    expect(state.focusedMonth, DateTime(2024, 2));
    expect(state.selectedDate, DateTime(2024, 2, 29));
    expect(state.selectedDay?.date, '2024-02-29');
  });

  test('applyFilter narrows transactions', () async {
    final container = makeContainer(transactions: [_tx('mine', today, 100), _tx('other', today, 50)]);
    await settle();
    container.read(calendarProvider.notifier).applyFilter(const TransactionFilter(accountIds: {'a2'}));
    final state = container.read(calendarProvider);
    expect(state.filter.isActive, isTrue);
    expect(state.dayTransactions.map((t) => t.id), ['other']);
    expect(state.month.totalExpense, 50);
  });

  test('lists recurring and debt items due on the selected day', () async {
    final key = todayAsLocalDate(today);
    final container = makeContainer(
      recurrings: [
        RecurringTransactionModel(
          id: 'r1',
          accountId: 'a1',
          type: TransactionType.expense,
          amount: 700,
          period: RecurringPeriod.monthly,
          nextDate: key,
          createdAt: DateTime.utc(2025),
          updatedAt: DateTime.utc(2025),
        ),
      ],
      debts: [
        DebtModel(
          id: 'd1',
          personName: 'Sari',
          type: DebtType.loan,
          amount: 1000,
          remainingAmount: 400,
          status: DebtStatus.active,
          dueDate: key,
          createdAt: DateTime.utc(2025),
          updatedAt: DateTime.utc(2025),
        ),
      ],
    );
    await container.read(debtListProvider.future);
    await settle();
    final state = container.read(calendarProvider);
    expect(state.dayScheduled.map((s) => s.kind), [CalendarScheduledKind.recurring, CalendarScheduledKind.debt]);
    expect(state.selectedDay?.scheduledCount, 2);
  });

  test('selectedDay is null when the selection is outside the focused month', () {
    final state = CalendarState(
      focusedMonth: DateTime(2025, 3),
      selectedDate: DateTime(2025, 4, 2),
      month: CalendarMonthData(
        month: DateTime(2025, 3),
        days: const [CalendarDaySummary(date: '2025-03-01')],
        totalIncome: 0,
        totalExpense: 0,
        averageDailyExpense: 0,
        spendingDays: 0,
      ),
    );
    expect(state.selectedDay, isNull);
  });
}
