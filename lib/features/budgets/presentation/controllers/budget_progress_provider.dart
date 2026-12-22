import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/budgets/domain/budget_model.dart';
import 'package:poka_ce/features/budgets/domain/budget_period_window.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_list_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'budget_progress_provider.g.dart';

/// Calculates the current cycle's total spent amount for [budget], reactively recomputing whenever transactions mutate.
@riverpod
Future<int> budgetProgress(Ref ref, BudgetModel budget) async {
  // Subscribe to transactions stream so progress automatically recalculates upon transaction mutations
  ref.watch(transactionListNotifierProvider);

  final repo = ref.read(budgetRepositoryProvider);

  final (start: startDate, end: endDate) = budgetPeriodWindow(budget, DateTime.now());

  final result = await repo.getSpentAmountForBudget(
    startDate: startDate,
    endDate: endDate,
    categoryId: budget.categoryId,
    accountId: budget.accountId,
  );

  switch (result) {
    case Success(value: final spent):
      return spent;
    case ErrorResult():
      return 0;
  }
}
