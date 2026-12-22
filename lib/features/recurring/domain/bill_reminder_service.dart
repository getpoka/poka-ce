/// Reminders for scheduled payments, shown the day before they are due.
library;

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/services/notification_service.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/upcoming_recurring.dart';
import 'package:poka_ce/i18n/strings.g.dart';

/// Provider for [BillReminderService].
final billReminderServiceProvider = Provider<BillReminderService>(
  (ref) => BillReminderService(notificationService: notificationService),
);

/// Keeps one pending reminder for the next occurrence of each scheduled payment.
class BillReminderService {
  /// Creates a [BillReminderService].
  new({required this._notificationService});

  final NotificationService _notificationService;
  Future<void> _queue = Future.value();

  /// Local hour of the reminder.
  static const int reminderHour = 9;

  /// The system limits how many alarms an app may hold.
  static const int maxReminders = 50;

  /// Replaces all pending reminders with those for [recurrings].
  ///
  /// Income needs no action, and a daily payment would remind every day, so
  /// neither gets a reminder.
  Future<void> reschedule(List<RecurringTransactionModel> recurrings, {DateTime? now}) => _enqueue(() async {
    await _notificationService.cancelBillReminders();
    final current = now ?? DateTime.now();
    final due = [
      for (final r in recurrings)
        if (r.isActive && r.type != TransactionType.income && r.period != RecurringPeriod.daily)
          (recurring: r, at: _reminderTime(r.nextDate)),
    ].where((e) => e.at.isAfter(current)).toList()..sort((a, b) => a.at.compareTo(b.at));

    for (final (:recurring, :at) in due.take(maxReminders)) {
      await _notificationService.scheduleBillReminder(
        recurringId: recurring.id,
        title: recurring.displayName,
        body: t.recurring.dueTomorrow,
        at: at,
      );
    }
  });

  /// Removes all pending reminders.
  Future<void> cancelAll() => _enqueue(_notificationService.cancelBillReminders);

  /// Asks the host OS for permission to show reminders.
  Future<bool> requestPermission() => _notificationService.requestNotificationPermission();

  /// Runs [action] after earlier changes, so that two updates cannot mix.
  Future<void> _enqueue(Future<void> Function() action) => _queue = _queue.then((_) => action());

  static DateTime _reminderTime(String nextDate) {
    final date = DateTime.parse(nextDate);
    return DateTime(date.year, date.month, date.day - 1, reminderHour);
  }
}
