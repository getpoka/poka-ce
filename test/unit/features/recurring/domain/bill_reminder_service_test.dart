import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/services/notification_service.dart';
import 'package:poka_ce/features/recurring/domain/bill_reminder_service.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

class _MockNotificationService extends Mock implements NotificationService {}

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
  late _MockNotificationService notifications;
  late BillReminderService service;
  late List<String> log;

  setUpAll(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
    registerFallbackValue(DateTime(2026));
  });
  setUp(() {
    log = [];
    notifications = _MockNotificationService();
    service = BillReminderService(notificationService: notifications);
    when(notifications.cancelBillReminders).thenAnswer((_) async => log.add('cancel'));
    when(
      () => notifications.scheduleBillReminder(
        recurringId: any(named: 'recurringId'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        at: any(named: 'at'),
      ),
    ).thenAnswer((i) async {
      await Future<void>.delayed(Duration.zero);
      log.add('${i.namedArguments[#title]} ${i.namedArguments[#body]} ${i.namedArguments[#at]}');
    });
  });

  test('reminds at 9 the day before, also across a month and year', () async {
    await service.reschedule([
      _recurring('b', '2027-01-01', note: 'Rent'),
      _recurring('a', '2026-12-25', note: 'Internet'),
    ], now: DateTime(2026, 12, 22, 12));
    expect(log, [
      'cancel',
      'Internet Due tomorrow 2026-12-24 09:00:00.000',
      'Rent Due tomorrow 2026-12-31 09:00:00.000',
    ]);
  });

  test('leaves out what needs no reminder or is too late for one', () async {
    await service.reschedule([
      _recurring('late', '2026-12-23'),
      _recurring('income', '2026-12-30', type: TransactionType.income),
      _recurring('daily', '2026-12-30', period: RecurringPeriod.daily),
      _recurring('paused', '2026-12-30', isActive: false),
    ], now: DateTime(2026, 12, 22, 9));
    expect(log, ['cancel']);
  });

  test('keeps only the soonest reminders within the limit', () async {
    await service.reschedule([
      for (var i = 0; i < 60; i++) _recurring('r$i', '2027-02-${(i % 28 + 1).toString().padLeft(2, '0')}'),
    ], now: DateTime(2026, 12, 22));
    expect(log.length, 1 + BillReminderService.maxReminders);
  });

  test('an update waits for the one before it', () async {
    final now = DateTime(2026, 12, 22);
    unawaited(service.reschedule([_recurring('a', '2026-12-30', note: 'Old')], now: now));
    unawaited(service.reschedule([_recurring('a', '2026-12-31', note: 'New')], now: now));
    await service.cancelAll();
    expect(log, [
      'cancel',
      'Old Due tomorrow 2026-12-29 09:00:00.000',
      'cancel',
      'New Due tomorrow 2026-12-30 09:00:00.000',
      'cancel',
    ]);
  });
}
