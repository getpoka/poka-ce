import 'dart:math' as math;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/utils/datetime_utils.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'debt_form_notifier.freezed.dart';
part 'debt_form_notifier.g.dart';

/// Form state holding user inputs, validation status, and linked account/category for debt/loan creation.
@freezed
abstract class DebtFormState with _$DebtFormState {
  const factory({
    DebtModel? initialDebt,
    @Default('') String accountId,
    @Default('') String categoryId,
    @Default('') String personName,
    @Default(DebtType.debt) DebtType type,
    @Default(0) int amount,
    int? disbursedAmount,
    @Default(DebtStatus.active) DebtStatus status,
    DateTime? dueDate,
    String? note,
    @Default(false) bool isSaving,
    @Default(false) bool isSuccess,
    String? error,
  }) = _DebtFormState;
}

/// Notifier managing input state and validation for creating or editing debts and loans.
@riverpod
class DebtForm extends _$DebtForm {
  @override
  DebtFormState build() {
    return const DebtFormState();
  }

  /// Initializes the form with an existing [debt] for editing, or with preset fields for creation.
  void init(
    DebtModel? debt, {
    String? initialPersonName,
    DebtType? initialType,
    int? initialAmount,
    int? initialDisbursedAmount,
    DateTime? initialDueDate,
    String? initialNote,
    String? initialAccountId,
    String? initialCategoryId,
  }) {
    if (debt != null) {
      state = DebtFormState(
        initialDebt: debt,
        personName: debt.personName,
        type: debt.type,
        amount: debt.amount,
        disbursedAmount: debt.disbursedAmount,
        status: debt.status,
        dueDate: debt.dueDate != null ? DateTime.tryParse(debt.dueDate!) : null,
        note: debt.note,
      );
    } else {
      state = DebtFormState(
        accountId: initialAccountId ?? '',
        categoryId: initialCategoryId ?? '',
        personName: initialPersonName ?? '',
        type: initialType ?? DebtType.debt,
        amount: initialAmount ?? 0,
        disbursedAmount: initialDisbursedAmount,
        dueDate: initialDueDate,
        note: initialNote,
      );
    }
  }

  /// Sets the linked wallet account for initial fund disbursement.
  void setAccountId(String id) => state = state.copyWith(accountId: id);

  /// Sets the categorization ID for the disbursement transaction.
  void setCategoryId(String id) => state = state.copyWith(categoryId: id);

  /// Sets the borrower or lender person's name.
  void setPersonName(String name) => state = state.copyWith(personName: name);

  /// Sets whether this record is a debt (borrowed) or loan (lent).
  void setType(DebtType type) => state = state.copyWith(type: type);

  /// Sets the total repayment obligation amount in the smallest currency unit.
  void setAmount(int amount) => state = state.copyWith(amount: amount);

  /// Sets the initial cash disbursed or lent in the smallest currency unit.
  void setDisbursedAmount(int? amount) => state = state.copyWith(disbursedAmount: amount);

  /// Sets the current settlement status (active or paid).
  void setStatus(DebtStatus status) => state = state.copyWith(status: status);

  /// Sets the optional payment due date.
  void setDueDate(DateTime? dueDate) => state = state.copyWith(dueDate: dueDate);

  /// Sets optional note or context about this debt/loan.
  void setNote(String? note) => state = state.copyWith(note: note);

  /// Validates and saves the debt record, creating the bound financial transaction on creation.
  Future<void> save() async {
    if (state.personName.trim().isEmpty) {
      state = state.copyWith(error: t.debts.personNameCannotBeEmpty, isSaving: false);
      return;
    }
    if (state.amount <= 0) {
      state = state.copyWith(error: t.debts.amountGreaterThanZero, isSaving: false);
      return;
    }
    final effectiveDisbursed = state.disbursedAmount ?? state.amount;
    if (effectiveDisbursed <= 0) {
      state = state.copyWith(error: t.debts.amountGreaterThanZero, isSaving: false);
      return;
    }
    if (state.amount < effectiveDisbursed) {
      state = state.copyWith(error: t.debts.totalAmountMustBeGreaterOrEqual, isSaving: false);
      return;
    }

    state = state.copyWith(isSaving: true, error: null);
    final repo = ref.read(debtRepositoryProvider);

    final now = DateTimeUtils.nowUtc();
    final initialDebt = state.initialDebt;
    // Repayments already made stay valid when the total changes.
    final remaining = initialDebt == null
        ? state.amount
        : math.max(0, state.amount - (initialDebt.amount - initialDebt.remainingAmount));
    final status = initialDebt == null || initialDebt.amount == state.amount
        ? state.status
        : (remaining == 0 ? DebtStatus.paid : DebtStatus.active);

    final model =
        initialDebt?.copyWith(
          personName: state.personName.trim(),
          type: state.type,
          amount: state.amount,
          disbursedAmount: state.disbursedAmount,
          remainingAmount: remaining,
          status: status,
          dueDate: state.dueDate != null ? todayAsLocalDate(state.dueDate) : null,
          note: state.note,
          updatedAt: now,
        ) ??
        DebtModel(
          id: const Uuid().v7(),
          personName: state.personName.trim(),
          type: state.type,
          amount: state.amount,
          disbursedAmount: state.disbursedAmount,
          remainingAmount: remaining,
          status: status,
          dueDate: state.dueDate != null ? todayAsLocalDate(state.dueDate) : null,
          note: state.note,
          createdAt: now,
          updatedAt: now,
        );

    final result = state.initialDebt == null
        ? await repo.createDebt(model, state.accountId, state.categoryId)
        : await repo.updateDebt(model);

    if (!ref.mounted) return;

    switch (result) {
      case Success():
        state = state.copyWith(isSaving: false, isSuccess: true);
      case ErrorResult(error: final failure):
        state = state.copyWith(error: failure.message, isSaving: false);
    }
  }
}
