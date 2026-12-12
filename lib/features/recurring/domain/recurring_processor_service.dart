/// Service that processes overdue recurring transactions by spawning real
/// transactions in the ledger and advancing the schedule's `nextDate`.
library;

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
import 'package:uuid/uuid.dart';

/// Processes all due recurring transactions as of `asOf` (typically today).
///
/// For each due recurring:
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
          final ok = await _processOne(recurring);
          if (ok) created++;
        }
        return Success(created);
    }
  }

  /// Processes a single due recurring: create transaction → advance `nextDate`.
  /// Returns `true` if both steps succeeded.
  Future<bool> _processOne(RecurringTransactionModel recurring) async {
    final now = DateTimeUtils.nowUtc();
    final transactionId = const Uuid().v7();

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
          id: const Uuid().v7(),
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

    // Advance next_date by one period.
    final nextDate = advance(recurring.nextDate, recurring.period);
    final updated = recurring.copyWith(nextDate: nextDate, updatedAt: now);

    final updateResult = await _recurringRepo.updateRecurring(updated);
    if (updateResult is ErrorResult) {
      talker.warning(
        'RecurringProcessorService: failed to advance nextDate for ${recurring.id}: '
        '${(updateResult as ErrorResult<void, Failure>).error.message}',
      );
      // Transaction was already created; still count as partial success but log.
      return true;
    }

    return true;
  }

  /// Computes the next due date after [current] (LocalDate 'YYYY-MM-DD') based on [period].
  ///
  /// Shared with the spending calendar so projected occurrences match what the processor will create.
  static String advance(String current, RecurringPeriod period) {
    final year = int.parse(current.substring(0, 4));
    final month = int.parse(current.substring(5, 7));
    final day = int.parse(current.substring(8, 10));
    final date = DateTime(year, month, day);
    final next = switch (period) {
      RecurringPeriod.daily => date.add(const Duration(days: 1)),
      RecurringPeriod.weekly => date.add(const Duration(days: 7)),
      RecurringPeriod.monthly => () {
        var nextYear = date.year;
        var nextMonth = date.month + 1;
        if (nextMonth > 12) {
          nextMonth = 1;
          nextYear++;
        }
        final daysInNextMonth = DateTime(nextYear, nextMonth + 1, 0).day;
        final nextDay = date.day > daysInNextMonth ? daysInNextMonth : date.day;
        return DateTime(nextYear, nextMonth, nextDay);
      }(),
      RecurringPeriod.yearly => () {
        final nextYear = date.year + 1;
        final daysInTargetMonth = DateTime(nextYear, date.month + 1, 0).day;
        final nextDay = date.day > daysInTargetMonth ? daysInTargetMonth : date.day;
        return DateTime(nextYear, date.month, nextDay);
      }(),
    };
    return todayAsLocalDate(next);
  }
}
