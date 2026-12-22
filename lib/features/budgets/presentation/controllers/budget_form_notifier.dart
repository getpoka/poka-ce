import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/utils/datetime_utils.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/budgets/domain/budget_model.dart';
import 'package:poka_ce/features/budgets/presentation/controllers/budget_list_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'budget_form_notifier.freezed.dart';
part 'budget_form_notifier.g.dart';

/// Form state capturing input values and validation for creating or editing a budget.
@freezed
abstract class BudgetFormState with _$BudgetFormState {
  const factory({
    BudgetModel? initialBudget,
    @Default('') String name,
    @Default(0) int amount,
    @Default(BudgetPeriod.monthly) BudgetPeriod period,
    int? resetDay,
    int? alertThreshold,
    DateTime? endDate,
    String? categoryId,
    String? accountId,
    @Default(false) bool isSaving,
    @Default(false) bool isSuccess,
    String? error,
  }) = _BudgetFormState;
}

/// Notifier managing budget creation and editing form state and persistence.
@riverpod
class BudgetFormNotifier extends _$BudgetFormNotifier {
  @override
  BudgetFormState build() {
    return const BudgetFormState();
  }

  /// Initializes the form with an existing [budget] for editing, or with optional initial values for creation.
  void init(
    BudgetModel? budget, {
    String? initialName,
    int? initialAmount,
    BudgetPeriod? initialPeriod,
    String? initialCategoryId,
    String? initialAccountId,
  }) {
    if (budget != null) {
      state = BudgetFormState(
        initialBudget: budget,
        name: budget.name,
        amount: budget.amount,
        period: budget.period,
        resetDay: budget.resetDay,
        alertThreshold: budget.alertThreshold,
        endDate: budget.endDate != null ? DateTime.parse(budget.endDate!) : null,
        categoryId: budget.categoryId,
        accountId: budget.accountId,
      );
    } else {
      state = BudgetFormState(
        name: initialName ?? '',
        amount: initialAmount ?? 0,
        period: initialPeriod ?? BudgetPeriod.monthly,
        categoryId: initialCategoryId,
        accountId: initialAccountId,
      );
    }
  }

  /// Sets the budget display name.
  void setName(String name) => state = state.copyWith(name: name);

  /// Sets the budget spending limit in the smallest currency unit.
  void setAmount(int amount) => state = state.copyWith(amount: amount);

  /// Sets the recurrence cycle period (e.g. monthly, weekly, yearly, custom).
  void setPeriod(BudgetPeriod period) => state = state.copyWith(period: period);

  /// Sets the monthly cycle reset day (1-31).
  void setResetDay(int? resetDay) => state = state.copyWith(resetDay: resetDay);

  /// Sets the notification alert threshold percentage (e.g. 80 for 80%).
  void setAlertThreshold(int? threshold) => state = state.copyWith(alertThreshold: threshold);

  /// Sets the expiration end date for custom period budgets.
  void setEndDate(DateTime? endDate) => state = state.copyWith(endDate: endDate);

  /// Binds the budget to a specific category, or `null` for an account-wide or global budget.
  void setCategoryId(String? categoryId) => state = state.copyWith(categoryId: categoryId);

  /// Binds the budget to a specific account, or `null` for category-wide or global budget.
  void setAccountId(String? accountId) => state = state.copyWith(accountId: accountId);

  /// Validates and submits the budget form, creating a new budget or updating an existing one.
  Future<void> save() async {
    if (state.name.trim().isEmpty) {
      state = state.copyWith(error: t.budgets.nameCannotBeEmpty, isSaving: false);
      return;
    }
    if (state.amount <= 0) {
      state = state.copyWith(error: t.budgets.amountGreaterThanZero, isSaving: false);
      return;
    }
    final resetDay = state.resetDay ?? 1;
    if (state.period == BudgetPeriod.monthly && (resetDay < 1 || resetDay > 31)) {
      state = state.copyWith(error: t.budgets.resetDay, isSaving: false);
      return;
    }
    state = state.copyWith(isSaving: true, error: null);
    final repo = ref.read(budgetRepositoryProvider);

    final now = DateTimeUtils.nowUtc();
    final model =
        state.initialBudget?.copyWith(
          name: state.name.trim(),
          amount: state.amount,
          period: state.period,
          resetDay: state.period == BudgetPeriod.monthly ? resetDay : null,
          alertThreshold: state.alertThreshold,
          endDate: state.period == BudgetPeriod.custom && state.endDate != null
              ? todayAsLocalDate(state.endDate)
              : null,
          categoryId: state.categoryId,
          accountId: state.accountId,
          updatedAt: now,
        ) ??
        BudgetModel(
          id: const Uuid().v7(),
          name: state.name.trim(),
          amount: state.amount,
          period: state.period,
          startDate: todayAsLocalDate(),
          resetDay: state.period == BudgetPeriod.monthly ? resetDay : null,
          alertThreshold: state.alertThreshold,
          endDate: state.period == BudgetPeriod.custom && state.endDate != null
              ? todayAsLocalDate(state.endDate)
              : null,
          categoryId: state.categoryId,
          accountId: state.accountId,
          createdAt: now,
          updatedAt: now,
        );

    final link = ref.keepAlive();
    try {
      final result = state.initialBudget == null ? await repo.createBudget(model) : await repo.updateBudget(model);

      switch (result) {
        case Success():
          ref.invalidate(budgetListProvider);
          if (ref.mounted) {
            state = state.copyWith(isSaving: false, isSuccess: true);
          }
        case ErrorResult(error: final failure):
          if (ref.mounted) {
            state = state.copyWith(error: failure.message, isSaving: false);
          }
      }
    } finally {
      link.close();
    }
  }
}
