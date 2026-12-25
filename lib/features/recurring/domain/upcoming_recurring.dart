/// Selection and naming of scheduled transactions that are due soon.
library;

import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

/// Active [recurrings] whose next occurrence is at most 7 days after [today],
/// soonest first.
List<RecurringTransactionModel> upcomingRecurrings(List<RecurringTransactionModel> recurrings, DateTime today) {
  final lastDay = todayAsLocalDate(DateTime(today.year, today.month, today.day + 7));
  return recurrings.where((r) => r.isActive && r.nextDate.compareTo(lastDay) <= 0).toList()..sort((a, b) {
    final byDate = a.nextDate.compareTo(b.nextDate);
    return byDate != 0 ? byDate : a.id.compareTo(b.id);
  });
}

/// The name a schedule is shown with.
extension RecurringDisplayName on RecurringTransactionModel {
  /// The user's note, or the kind of transaction when there is none.
  String get displayName {
    final text = note?.trim() ?? '';
    if (text.isNotEmpty) return text;
    return switch (type) {
      TransactionType.income => t.recurring.recurringIncome,
      TransactionType.expense => t.recurring.recurringExpense,
      TransactionType.transfer => t.recurring.recurringTransfer,
    };
  }
}
