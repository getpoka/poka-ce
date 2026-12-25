import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/upcoming_recurring.dart';
import 'package:poka_ce/i18n/strings.g.dart';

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
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  test('lists active schedules up to 7 days ahead, soonest first', () {
    final result = upcomingRecurrings([
      _recurring('late', '2027-01-06'),
      _recurring('last', '2027-01-05'),
      _recurring('today', '2026-12-29'),
      _recurring('overdue', '2026-12-20'),
      _recurring('paused', '2026-12-30', isActive: false),
    ], DateTime(2026, 12, 29, 23, 59));
    expect(result.map((r) => r.id), ['overdue', 'today', 'last']);
  });

  test('counts calendar days when clocks change', () {
    final result = upcomingRecurrings([
      _recurring('a', '2026-03-12'),
      _recurring('b', '2026-03-13'),
    ], DateTime(2026, 3, 5));
    expect(result.map((r) => r.id), ['a']);
  });

  test('is named after its note, or its type without one', () {
    expect(_recurring('a', '2026-01-01', note: ' Rent ').displayName, 'Rent');
    expect(_recurring('a', '2026-01-01', note: ' ').displayName, 'Recurring Expense');
    expect(_recurring('a', '2026-01-01', type: TransactionType.income).displayName, 'Recurring Income');
    expect(_recurring('a', '2026-01-01', type: TransactionType.transfer).displayName, 'Recurring Transfer');
  });
}
