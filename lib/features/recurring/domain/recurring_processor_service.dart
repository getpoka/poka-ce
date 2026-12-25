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
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:uuid/data.dart';
import 'package:uuid/uuid.dart';

/// Processes all due recurring transactions as of `asOf` (typically today).
///
/// For each due recurring, once per missed period:
/// 1. Creates a real `TransactionModel` linked via `recurringTransactionId`.
/// 2. Advances `RecurringTransactionModel.nextDate` to the next period.
///
/// A single occurrence can also be recorded or skipped before it is due.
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

    final Set<String> history;
    switch (await _postedDates(recurring.id)) {
      case Success(:final value):
        history = value;
      case ErrorResult():
        return 0;
    }

    final anchorDay = resolveAnchorDay(recurring.nextDate, recurring.period, history);
    var current = recurring;
    var created = 0;

    while (current.nextDate.compareTo(asOfDate) <= 0) {
      // Already posted when an earlier run saved the transaction but could not
      // move the schedule forward.
      if (!history.contains(current.nextDate)) {
        final result = await _createOccurrence(current, revision: recurring.updatedAt);
        if (result is ErrorResult) break;
        created++;
      }

      final moved = await _moveTo(current, advance(current.nextDate, current.period, anchorDay: anchorDay));
      if (moved is! Success<RecurringTransactionModel, Failure>) break;
      current = moved.value;
    }
    return created;
  }

  /// Records the occurrence of [recurring] on its `nextDate`, also when that day
  /// is still ahead, and moves the schedule to the following one.
  ///
  /// The transaction keeps the due date and gets the id the automatic run would
  /// use, so another copy of the ledger does not add it again. [amount] applies
  /// to this occurrence only.
  ///
  /// Returns false when the occurrence was already handled in the meantime.
  Future<Result<bool, Failure>> recordNext(RecurringTransactionModel recurring, {int? amount}) =>
      _settleNext(recurring, record: true, amount: amount);

  /// Moves [recurring] past its `nextDate` without recording a transaction.
  ///
  /// Returns false when the occurrence was already handled in the meantime.
  Future<Result<bool, Failure>> skipNext(RecurringTransactionModel recurring) => _settleNext(recurring, record: false);

  /// Brings back the occurrence of [before] that [skipNext] moved past.
  ///
  /// Returns false when the schedule was changed since.
  Future<Result<bool, Failure>> undoSkip(RecurringTransactionModel before, {required String skippedTo}) async {
    switch (await _recurringRepo.getRecurringById(before.id)) {
      case ErrorResult(:final error):
        return ErrorResult(error);
      case Success(:final value):
        if (value.nextDate != skippedTo) return const Success(false);
        return _handled(await _moveTo(value, before.nextDate));
    }
  }

  Future<Result<bool, Failure>> _settleNext(
    RecurringTransactionModel recurring, {
    required bool record,
    int? amount,
  }) async {
    if (amount != null && amount <= 0) return ErrorResult(ValidationFailure(t.recurring.amountGreaterThanZero));

    final RecurringTransactionModel current;
    switch (await _recurringRepo.getRecurringById(recurring.id)) {
      case ErrorResult(:final error):
        return ErrorResult(error);
      case Success(:final value):
        current = value;
    }
    if (!current.isActive || current.nextDate != recurring.nextDate) return const Success(false);
    if (record && current.type == TransactionType.transfer && current.destinationAccountId == null) {
      return ErrorResult(ValidationFailure(t.recurring.selectDestinationPrompt));
    }

    final Set<String> history;
    switch (await _postedDates(current.id)) {
      case ErrorResult(:final error):
        return ErrorResult(error);
      case Success(:final value):
        history = value;
    }

    if (record && !history.contains(current.nextDate)) {
      final created = await _createOccurrence(
        amount == null ? current : current.copyWith(amount: amount),
        revision: current.updatedAt,
      );
      if (created case ErrorResult(:final error)) return ErrorResult(error);
    }

    final anchorDay = resolveAnchorDay(current.nextDate, current.period, history);
    return _handled(await _moveTo(current, advance(current.nextDate, current.period, anchorDay: anchorDay)));
  }

  static Result<bool, Failure> _handled(Result<RecurringTransactionModel, Failure> moved) => switch (moved) {
    Success() => const Success(true),
    ErrorResult(:final error) => ErrorResult(error),
  };

  /// Saves [recurring] with [nextDate] and returns the saved schedule.
  Future<Result<RecurringTransactionModel, Failure>> _moveTo(
    RecurringTransactionModel recurring,
    String nextDate,
  ) async {
    final updated = recurring.copyWith(nextDate: nextDate, updatedAt: DateTimeUtils.nowUtc());
    switch (await _recurringRepo.updateRecurring(updated)) {
      case Success():
        return Success(updated);
      case ErrorResult(:final error):
        talker.warning('RecurringProcessorService: failed to move ${recurring.id} to $nextDate: ${error.message}');
        return ErrorResult(error);
    }
  }

  /// Dates (`'YYYY-MM-DD'`) this schedule already has a transaction for.
  Future<Result<Set<String>, Failure>> _postedDates(String recurringId) async {
    await for (final result in _transactionRepo.watchTransactions(recurringIds: {recurringId})) {
      switch (result) {
        case Success(:final value):
          return Success({for (final tx in value) tx.transactionDate.substring(0, 10)});
        case ErrorResult(:final error):
          talker.warning('RecurringProcessorService: failed to read history of $recurringId: ${error.message}');
          return ErrorResult(error);
      }
    }
    return const Success({});
  }

  /// Saves the transaction for the occurrence on `recurring.nextDate`.
  Future<Result<void, Failure>> _createOccurrence(
    RecurringTransactionModel recurring, {
    required DateTime revision,
  }) async {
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
    if (txResult case ErrorResult(:final error)) {
      talker.warning('RecurringProcessorService: failed to create tx for ${recurring.id}: ${error.message}');
    }
    return txResult;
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
  /// Months without a transaction, such as skipped ones, are passed over.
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
    if (dayByMonth.isEmpty) return anchor;
    final firstMonth = dayByMonth.keys.reduce((a, b) => a.compareTo(b) < 0 ? a : b);
    String monthOf(DateTime value) => todayAsLocalDate(value).substring(0, 7);

    while (date.day == DateTime(date.year, date.month + 1, 0).day) {
      var previousMonth = DateTime(date.year, date.month - monthStep);
      while (!dayByMonth.containsKey(monthOf(previousMonth)) && monthOf(previousMonth).compareTo(firstMonth) > 0) {
        previousMonth = DateTime(previousMonth.year, previousMonth.month - monthStep);
      }
      final previousDay = dayByMonth[monthOf(previousMonth)];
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
