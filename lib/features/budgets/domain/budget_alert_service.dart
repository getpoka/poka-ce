import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/services/notification_service.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:poka_ce/features/budgets/domain/budget_model.dart';
import 'package:poka_ce/features/budgets/domain/budget_period_window.dart';
import 'package:poka_ce/features/budgets/domain/i_budget_repository.dart';
import 'package:poka_ce/i18n/strings.g.dart';

/// Domain service that monitors budget utilization and dispatches threshold alert notifications.
class BudgetAlertService {
  /// Creates a [BudgetAlertService] with the provided [IBudgetRepository].
  const new({required IBudgetRepository budgetRepository}) : _budgetRepo = budgetRepository;

  final IBudgetRepository _budgetRepo;

  /// Evaluates all budgets and triggers local notifications if the threshold is exceeded.
  Future<void> checkAlerts() async {
    try {
      final budgetsResult = await _budgetRepo.getBudgets();
      if (budgetsResult is! Success<List<BudgetModel>, Failure>) return;
      final budgets = budgetsResult.value;

      final now = DateTime.now();

      for (final budget in budgets) {
        if (budget.alertThreshold == null || budget.alertThreshold! <= 0) continue;

        final (start: startDate, end: endDate) = budgetPeriodWindow(budget, now);

        final spentResult = await _budgetRepo.getSpentAmountForBudget(
          startDate: startDate,
          endDate: endDate,
          categoryId: budget.categoryId,
          accountId: budget.accountId,
        );

        if (spentResult is Success<int, Failure>) {
          final spent = spentResult.value;
          final percentage = (spent / budget.amount) * 100;

          if (percentage >= budget.alertThreshold!) {
            await notificationService.showNotification(
              id: budget.id.hashCode,
              title: t.budgets.budgetAlert(name: budget.name),
              body: t.budgets.budgetExceededAlert(percentage: percentage.toStringAsFixed(1), name: budget.name),
            );
          }
        }
      }
    } on Object catch (e, st) {
      talker.handle(e, st, 'BudgetAlertService.checkAlerts');
    }
  }
}
