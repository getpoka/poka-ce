import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/recurring/domain/bill_reminder_service.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';

/// Updates the payment reminders whenever the schedules change.
///
/// Watch it once from the shell.
final billReminderSyncProvider = Provider<void>((ref) {
  ref.listen(recurringListProvider, (_, next) {
    if (next.isLoading || next.error != null) return;
    unawaited(ref.read(billReminderServiceProvider).reschedule(next.recurrings));
  }, fireImmediately: true);
});
