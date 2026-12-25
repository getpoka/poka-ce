import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/recurring/domain/bill_reminder_service.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/bill_reminder_sync_provider.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';

class _MockReminders extends Mock implements BillReminderService {}

class _List extends RecurringListNotifier {
  @override
  RecurringListState build() => const RecurringListState(isLoading: true);
  void emit(RecurringListState value) => state = value;
}

RecurringTransactionModel _recurring(
  String id,
  String nextDate, {
  TransactionType type = TransactionType.expense,
  RecurringPeriod period = RecurringPeriod.monthly,
  bool isActive = true,
  String? note,
}) => RecurringTransactionModel(
  id: id,
  accountId: 'a1',
  type: type,
  amount: 1550,
  period: period,
  nextDate: nextDate,
  isActive: isActive,
  note: note,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  test('follows the loaded schedules and ignores loading and errors', () async {
    final reminders = _MockReminders();
    when(() => reminders.reschedule(any())).thenAnswer((_) async {});
    final container = ProviderContainer(
      overrides: [
        billReminderServiceProvider.overrideWithValue(reminders),
        recurringListProvider.overrideWith(_List.new),
      ],
    );
    addTearDown(container.dispose);
    container.listen(billReminderSyncProvider, (_, _) {});
    final list = container.read(recurringListProvider.notifier) as _List;
    verifyNever(() => reminders.reschedule(any()));

    list.emit(const RecurringListState(error: 'x'));
    await container.pump();
    verifyNever(() => reminders.reschedule(any()));

    final recurrings = [_recurring('a', '2026-12-30')];
    list.emit(RecurringListState(recurrings: recurrings));
    await container.pump();
    verify(() => reminders.reschedule(recurrings)).called(1);

    list.emit(const RecurringListState());
    await container.pump();
    verify(() => reminders.reschedule(const [])).called(1);
  });
}
