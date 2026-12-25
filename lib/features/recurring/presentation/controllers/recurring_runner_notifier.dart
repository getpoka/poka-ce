/// Notifier that runs the recurring-transaction processor on app startup.
///
/// Watch [recurringRunnerProvider] once from the shell to trigger processing.
library;

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:poka_ce/features/recurring/domain/recurring_processor_service.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';

/// Sealed result type for the runner's outcome.
sealed class RecurringRunnerState {
  const new();
}

/// Runner hasn't started yet or is in progress.
class RecurringRunnerIdle extends RecurringRunnerState {
  const new();
}

/// Runner completed successfully with [processed] transactions created.
class RecurringRunnerDone extends RecurringRunnerState {
  const new(this.processed);
  final int processed;
}

/// Runner encountered an error.
class RecurringRunnerError extends RecurringRunnerState {
  const new(this.message);
  final String message;
}

/// Processes all overdue recurring transactions when the app starts.
class RecurringRunnerNotifier extends Notifier<RecurringRunnerState> {
  @override
  RecurringRunnerState build() {
    Future.microtask(_run);
    return const RecurringRunnerIdle();
  }

  Future<void> _run() async {
    await ref.read(recurringRunnerGateProvider)();
    if (!ref.mounted) return;

    final recurringRepo = ref.read(recurringRepositoryProvider);
    final transactionRepo = ref.read(transactionRepositoryProvider);

    final service = RecurringProcessorService(
      recurringRepository: recurringRepo,
      transactionRepository: transactionRepo,
    );

    final today = DateTime.now();
    final result = await service.run(today);
    if (!ref.mounted) return;

    switch (result) {
      case Success(:final value) when value > 0:
        talker.info('RecurringRunner: processed $value recurring transaction(s).');
        // Refresh list so UI reflects newly created entries.
        await ref.read(recurringListProvider.notifier).refresh();
        if (!ref.mounted) return;
        state = RecurringRunnerDone(value);
      case Success():
        state = const RecurringRunnerDone(0);
      case ErrorResult(:final error):
        talker.warning('RecurringRunner: ${error.message}');
        state = RecurringRunnerError(error.message);
    }
  }
}

/// Waited for before overdue transactions are recorded; completes at once by default.
///
/// Can be overridden in the root ProviderScope when newer schedules may still arrive.
final recurringRunnerGateProvider = Provider<Future<void> Function()>((ref) => () async {});

/// Provider that automatically runs recurring processing on first watch.
final recurringRunnerProvider = NotifierProvider<RecurringRunnerNotifier, RecurringRunnerState>(
  RecurringRunnerNotifier.new,
);
