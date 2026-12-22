import 'dart:async';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/budgets/domain/budget_alert_service_provider.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/dashboard_notifier.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_processor_service.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_list_notifier.dart';

/// Provider for [RecurringOccurrenceController].
final recurringOccurrenceControllerProvider = Provider<RecurringOccurrenceController>(
  RecurringOccurrenceController.new,
);

/// Records or skips the next occurrence of a schedule and refreshes the lists.
class RecurringOccurrenceController {
  /// Creates a [RecurringOccurrenceController].
  new(this._ref);

  final Ref _ref;
  Future<void> _last = Future.value();

  RecurringProcessorService get _service => RecurringProcessorService(
    recurringRepository: _ref.read(recurringRepositoryProvider),
    transactionRepository: _ref.read(transactionRepositoryProvider),
  );

  /// Records the next occurrence of [recurring] with [amount] in minor units.
  Future<Result<bool, Failure>> record(RecurringTransactionModel recurring, {required int amount}) =>
      _run(() => _service.recordNext(recurring, amount: amount), type: recurring.type);

  /// Skips the next occurrence of [recurring].
  Future<Result<bool, Failure>> skip(RecurringTransactionModel recurring) => _run(() => _service.skipNext(recurring));

  /// Brings back the occurrence of [before] while the schedule is still on [skippedTo].
  Future<Result<bool, Failure>> undoSkip(RecurringTransactionModel before, {required String skippedTo}) =>
      _run(() => _service.undoSkip(before, skippedTo: skippedTo));

  /// The date [recurring] is on now, or null when it cannot be read.
  Future<String?> nextDateOf(RecurringTransactionModel recurring) async =>
      switch (await _ref.read(recurringRepositoryProvider).getRecurringById(recurring.id)) {
        Success(:final value) => value.nextDate,
        ErrorResult() => null,
      };

  /// Runs one action at a time, so a double tap finds the first one finished.
  Future<Result<bool, Failure>> _run(Future<Result<bool, Failure>> Function() action, {TransactionType? type}) async {
    final previous = _last;
    final done = Completer<void>();
    _last = done.future;
    await previous;
    try {
      final result = await action();
      if (!_ref.mounted) return result;
      await _ref.read(recurringListProvider.notifier).refresh();
      if (!_ref.mounted || type == null) return result;
      unawaited(_ref.read(dashboardProvider.notifier).refresh());
      unawaited(_ref.read(transactionListNotifierProvider.notifier).refresh());
      if (type == TransactionType.expense) unawaited(_ref.read(budgetAlertServiceProvider).checkAlerts());
      return result;
    } finally {
      done.complete();
    }
  }
}
