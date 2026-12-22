/// Service that processes overdue recurring transactions by spawning real
/// transactions in the ledger and advancing the schedule's `nextDate`.
library;

import 'dart:math' as math;

import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/utils/datetime_utils.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/recurring/domain/i_recurring_repository.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/transactions/domain/i_transaction_repository.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:uuid/data.dart';
import 'package:uuid/uuid.dart';

/// Processes all due recurring transactions as of `asOf` (typically today).
///
/// For each due recurring, once per missed period:
/// 1. Creates a real `TransactionModel` linked via `recurringTransactionId`.
/// 2. Advances `RecurringTransactionModel.nextDate` to the next period.
///
/// Returns the number of transactions successfully created.
class RecurringProcessorService {
  /// Creates a [RecurringProcessorService].
  const new({required IRecurringRepository recurringRepository, required ITransactionRepository transactionRepository})
    : _recurringRepo = recurringRepository,
      _transactionRepo = transactionRepository;

  final IRecurringRepository _recurringRepo;
  final ITransactionRepository _transactionRepo;

  /// Runs the processor for all transactions due on or before [asOf].
  ///
  /// [asOf] is converted to a LocalDate string ('YYYY-MM-DD') for comparison.
  /// Returns the count of transactions created, or a [Failure] if the
  /// due-list query itself failed.
  Future<Result<int, Failure>> run(DateTime asOf) async {
    // Convert to LocalDate string for comparison with nextDate TextColumn.
    final asOfDate = todayAsLocalDate(asOf);
    final dueResult = await _recurringRepo.getDueRecurringTransactions(asOfDate);

    switch (dueResult) {
      case ErrorResult(:final error):
        return ErrorResult(error);
      case Success(:final value):
        var created = 0;
        for (final recurring in value) {
          created += await _processSchedule(recurring, asOfDate);
        }
        return Success(created);
    }
  }

  /// Creates every occurrence of [recurring] due up to [asOfDate] and moves the
  /// schedule past it. Returns the number of transactions created.
  Future<int> _processSchedule(RecurringTransactionModel recurring, String asOfDate) async {
    if (recurring.type == TransactionType.transfer && recurring.destinationAccountId == null) {
      talker.warning('RecurringProcessorService: ${recurring.id} has no destination account, skipped');
      return 0;
    }

    final history = await _postedDates(recurring.id);
    if (history == null) return 0;

    final anchorDay = resolveAnchorDay(recurring.nextDate, recurring.period, history);
    var current = recurring;
    var created = 0;

    while (current.nextDate.compareTo(asOfDate) <= 0) {
      // Already posted when an earlier run saved the transaction but could not
      // move the schedule forward.
      if (!history.contains(current.nextDate)) {
        final ok = await _createOccurrence(current, revision: recurring.updatedAt);
        if (!ok) break;
        created++;
      }

      final updated = current.copyWith(
        nextDate: advance(current.nextDate, current.period, anchorDay: anchorDay),
        updatedAt: DateTimeUtils.nowUtc(),
      );
      final updateResult = await _recurringRepo.updateRecurring(updated);
      if (updateResult is ErrorResult<void, Failure>) {
        talker.warning(
          'RecurringProcessorService: failed to advance nextDate for ${recurring.id}: ${updateResult.error.message}',
        );
        break;
      }
      current = updated;
    }
    return created;
  }

  /// Dates (`'YYYY-MM-DD'`) this schedule already has a transaction for, or null
  /// when they cannot be read.
  Future<Set<String>?> _postedDates(String recurringId) async {
    await for (final result in _transactionRepo.watchTransactions(recurringIds: {recurringId})) {
      switch (result) {
        case Success(:final value):
          return {for (final tx in value) tx.transactionDate.substring(0, 10)};
        case ErrorResult(:final error):
          talker.warning('RecurringProcessorService: failed to read history of $recurringId: ${error.message}');
          return null;
      }
    }
    return const {};
  }

  /// Saves the transaction for the occurrence on `recurring.nextDate`.
  Future<bool> _createOccurrence(RecurringTransactionModel recurring, {required DateTime revision}) async {
    final now = DateTimeUtils.nowUtc();
    final transactionId = _occurrenceId(recurring, revision, 'transaction');

    // transactionDate is a LocalDateTime string. recurring.nextDate is a LocalDate ('YYYY-MM-DD'),
    // so we append midnight time to form a valid LocalDateTime ('YYYY-MM-DDTHH:mm:ss').
    final transactionDate = '${recurring.nextDate}T00:00:00';

    // Build the real transaction from the recurring blueprint.
    final transaction = TransactionModel(
      id: transactionId,
      accountId: recurring.accountId,
      destinationAccountId: recurring.destinationAccountId,
      type: recurring.type,
      amount: recurring.amount,
      transactionDate: transactionDate,
      note: recurring.note,
      recurringTransactionId: recurring.id,
      createdAt: now,
      updatedAt: now,
      items: [
        TransactionItemModel(
          id: _occurrenceId(recurring, revision, 'item'),
          transactionId: transactionId,
          amount: recurring.amount,
          categoryId: recurring.categoryId,
          allocation: recurring.allocation,
          note: recurring.note,
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );

    final txResult = await _transactionRepo.createTransaction(transaction);
    if (txResult is ErrorResult) {
      talker.warning(
        'RecurringProcessorService: failed to create tx for ${recurring.id}: '
        '${(txResult as ErrorResult<void, Failure>).error.message}',
      );
      return false;
    }

    return true;
  }

  /// A UUIDv7 that is the same wherever this occurrence is created from the same
  /// [revision] of the schedule, so copies of the ledger do not each add their own.
  static String _occurrenceId(RecurringTransactionModel recurring, DateTime revision, String kind) {
    final date = DateTime.parse('${recurring.nextDate}T00:00:00Z');
    final seconds = revision.millisecondsSinceEpoch ~/ 1000;
    final digest = Uuid.parse(
      const Uuid().v5(Namespace.url.value, '$kind/${recurring.id}/${recurring.nextDate}/$seconds'),
    );
    return const Uuid().v7(config: V7Options(date.millisecondsSinceEpoch, digest.sublist(0, 10)));
  }

  /// The day of the month a schedule belongs to.
  ///
  /// A schedule on the 31st sits on a shorter month's last day for a while.
  /// Following the [postedDates] back through those months finds the real day.
  static int resolveAnchorDay(String nextDate, RecurringPeriod period, Set<String> postedDates) {
    var date = DateTime.parse(nextDate);
    var anchor = date.day;
    final monthStep = switch (period) {
      RecurringPeriod.monthly => 1,
      RecurringPeriod.yearly => 12,
      RecurringPeriod.daily || RecurringPeriod.weekly => 0,
    };
    if (monthStep == 0) return anchor;

    final dayByMonth = {for (final posted in postedDates) posted.substring(0, 7): DateTime.parse(posted).day};
    while (date.day == DateTime(date.year, date.month + 1, 0).day) {
      final previousMonth = DateTime(date.year, date.month - monthStep);
      final previousDay = dayByMonth[todayAsLocalDate(previousMonth).substring(0, 7)];
      if (previousDay == null) break;
      date = DateTime(previousMonth.year, previousMonth.month, previousDay);
      // A shorter day in between means the schedule was changed at that point.
      if (previousDay < anchor && previousDay != DateTime(date.year, date.month + 1, 0).day) break;
      anchor = math.max(anchor, previousDay);
    }
    return anchor;
  }

  /// Computes the next due date after [current] (LocalDate 'YYYY-MM-DD') based on [period].
  ///
  /// [anchorDay] is the day a monthly or yearly schedule returns to after a
  /// shorter month; it defaults to the day of [current].
  ///
  /// Shared with the spending calendar so projected occurrences match what the processor will create.
  static String advance(String current, RecurringPeriod period, {int? anchorDay}) {
    final year = int.parse(current.substring(0, 4));
    final month = int.parse(current.substring(5, 7));
    final day = int.parse(current.substring(8, 10));

    // Calendar arithmetic: adding 24 hours can stay on the same date when clocks go back.
    final next = switch (period) {
      RecurringPeriod.daily => DateTime(year, month, day + 1),
      RecurringPeriod.weekly => DateTime(year, month, day + 7),
      RecurringPeriod.monthly => _dayInMonth(year, month + 1, anchorDay ?? day),
      RecurringPeriod.yearly => _dayInMonth(year + 1, month, anchorDay ?? day),
    };
    return todayAsLocalDate(next);
  }

  /// [day] in the given month, or the month's last day when it is shorter.
  static DateTime _dayInMonth(int year, int month, int day) =>
      DateTime(year, month, math.min(day, DateTime(year, month + 1, 0).day));
}
