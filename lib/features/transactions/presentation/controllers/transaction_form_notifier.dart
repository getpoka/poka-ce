import 'package:flutter/foundation.dart';
import 'package:poka_ce/app/providers/use_case_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/budgets/domain/budget_alert_service_provider.dart';
import 'package:poka_ce/features/transactions/domain/split_item.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/shared/utils/math_evaluator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transaction_form_notifier.g.dart';

/// Arguments supplied when initializing the transaction form notifier.
@immutable
class TransactionFormArgs {
  /// Creates a [TransactionFormArgs] parameter bundle.
  const new({
    this.initialType,
    this.initialTransaction,
    this.template,
    this.initialAmount,
    this.initialNote,
    this.initialAccountId,
    this.initialDestinationAccountId,
    this.initialCategoryId,
    this.initialDate,
    this.precision = 0,
  });

  final TransactionType? initialType;
  final TransactionModel? initialTransaction;

  /// An existing transaction whose details prefill a new one.
  final TransactionModel? template;
  final String? initialAmount;
  final String? initialNote;
  final String? initialAccountId;
  final String? initialDestinationAccountId;
  final String? initialCategoryId;
  final DateTime? initialDate;
  final int precision;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TransactionFormArgs &&
          runtimeType == other.runtimeType &&
          initialType == other.initialType &&
          initialTransaction == other.initialTransaction &&
          template == other.template &&
          initialAmount == other.initialAmount &&
          initialNote == other.initialNote &&
          initialAccountId == other.initialAccountId &&
          initialDestinationAccountId == other.initialDestinationAccountId &&
          initialCategoryId == other.initialCategoryId &&
          initialDate == other.initialDate &&
          precision == other.precision;

  @override
  int get hashCode =>
      initialType.hashCode ^
      initialTransaction.hashCode ^
      template.hashCode ^
      initialAmount.hashCode ^
      initialNote.hashCode ^
      initialAccountId.hashCode ^
      initialDestinationAccountId.hashCode ^
      initialCategoryId.hashCode ^
      initialDate.hashCode ^
      precision.hashCode;
}

/// State representing an active transaction form entry.
@immutable
class TransactionFormState {
  /// Creates a [TransactionFormState] with current input values.
  const new({
    required this.type,
    required this.amountExpression,
    required this.note,
    required this.date,
    this.accountId,
    this.destinationAccountId,
    this.categoryId,
    this.allocation,
    this.splitItems,
    this.historyExpression,
    this.isLoading = false,
    this.error,
    this.isSuccess = false,
  });

  final TransactionType type;
  final String? accountId;
  final String? destinationAccountId;
  final String? categoryId;
  final String amountExpression;
  final String? historyExpression;
  final String note;
  final DateTime date;
  final TransactionAllocation? allocation;
  final List<SplitItem>? splitItems;

  final bool isLoading;
  final String? error;
  final bool isSuccess;

  TransactionFormState copyWith({
    TransactionType? type,
    String? Function()? accountId,
    String? Function()? destinationAccountId,
    String? Function()? categoryId,
    String? amountExpression,
    String? Function()? historyExpression,
    String? note,
    DateTime? date,
    TransactionAllocation? Function()? allocation,
    List<SplitItem>? Function()? splitItems,
    bool? isLoading,
    String? Function()? error,
    bool? isSuccess,
  }) {
    return TransactionFormState(
      type: type ?? this.type,
      accountId: accountId != null ? accountId() : this.accountId,
      destinationAccountId: destinationAccountId != null ? destinationAccountId() : this.destinationAccountId,
      categoryId: categoryId != null ? categoryId() : this.categoryId,
      amountExpression: amountExpression ?? this.amountExpression,
      historyExpression: historyExpression != null ? historyExpression() : this.historyExpression,
      note: note ?? this.note,
      date: date ?? this.date,
      allocation: allocation != null ? allocation() : this.allocation,
      splitItems: splitItems != null ? splitItems() : this.splitItems,
      isLoading: isLoading ?? this.isLoading,
      error: error != null ? error() : this.error,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

/// Controller managing form input, split items, in-place math evaluation, and submission
/// for creating and updating transactions.
@riverpod
class TransactionFormNotifier extends _$TransactionFormNotifier {
  @override
  TransactionFormState build(TransactionFormArgs args) {
    final initialTransaction = args.initialTransaction;
    final source = initialTransaction ?? args.template;
    final isInitialSplit = source != null && source.items.length > 1;
    final initialSplits = isInitialSplit
        ? source.items
              .map(
                (i) => SplitItem(
                  // Items of a new transaction get their own ids.
                  id: initialTransaction != null ? i.id : null,
                  categoryId: i.categoryId,
                  amount: i.amount,
                  note: i.note,
                  allocation: i.allocation,
                ),
              )
              .toList()
        : null;

    final firstItem = source?.items.firstOrNull;

    final initialDate = initialTransaction != null
        ? DateTime.parse(initialTransaction.transactionDate)
        : (args.initialDate ?? DateTime.now());

    final initialExpr = source != null
        ? source.amount.toMajorExpression(precision: args.precision)
        : args.initialAmount ?? '';

    return TransactionFormState(
      type: source?.type ?? args.initialType ?? TransactionType.expense,
      amountExpression: initialExpr,
      note: source?.note ?? args.initialNote ?? '',
      date: initialDate,
      accountId: source?.accountId ?? args.initialAccountId,
      destinationAccountId: source?.destinationAccountId ?? args.initialDestinationAccountId,
      categoryId: firstItem != null ? firstItem.categoryId : args.initialCategoryId,
      allocation: firstItem?.allocation,
      splitItems: initialSplits,
    );
  }

  // ─── Mutations ─────────────────────────────────────────────────────────────

  /// Updates the transaction type (income, expense, or transfer).
  void setType(TransactionType type) {
    state = state.copyWith(type: type, splitItems: type != TransactionType.expense ? () => null : null);
  }

  /// Sets the primary/source account ID.
  void setAccount(String id) => state = state.copyWith(accountId: () => id);

  /// Sets the destination account ID for transfers.
  void setDestinationAccount(String id) => state = state.copyWith(destinationAccountId: () => id);

  /// Sets the category ID.
  void setCategory(String? id) => state = state.copyWith(categoryId: () => id);

  /// Clears chosen categories that are not in [activeCategoryIds], so a template
  /// cannot bring back a category that was removed since.
  void keepActiveCategories(Set<String> activeCategoryIds) {
    bool isGone(String? id) => id != null && !activeCategoryIds.contains(id);
    final splits = state.splitItems;
    state = state.copyWith(
      categoryId: isGone(state.categoryId) ? () => null : null,
      splitItems: splits != null && splits.any((i) => isGone(i.categoryId))
          ? () => [
              for (final i in splits)
                if (isGone(i.categoryId)) i.copyWith(categoryId: null, categoryName: null) else i,
            ]
          : null,
    );
  }

  /// Sets the transaction note text.
  void setNote(String note) => state = state.copyWith(note: note);

  /// Sets the date when the transaction occurred.
  void setDate(DateTime date) => state = state.copyWith(date: date);

  /// Sets the budget allocation (needs, wants, or savings).
  void setAllocation(TransactionAllocation? allocation) => state = state.copyWith(allocation: () => allocation);

  /// Sets the list of split items, updating total amount expression accordingly.
  void setSplitItems(List<SplitItem>? items, {int? precision}) {
    if (items == null) {
      state = state.copyWith(splitItems: () => null, amountExpression: '', historyExpression: () => null);
      return;
    }

    final effectivePrecision = precision ?? args.precision;
    final total = items.fold<int>(0, (sum, item) => sum + item.amount);
    state = state.copyWith(
      splitItems: () => items,
      amountExpression: total.toMajorExpression(precision: effectivePrecision),
      historyExpression: () => null,
    );
  }

  /// Swaps source and destination accounts (convenience for transfer transactions).
  void swapAccounts() {
    final temp = state.accountId;
    state = state.copyWith(accountId: () => state.destinationAccountId, destinationAccountId: () => temp);
  }

  // ─── Numpad Logic ──────────────────────────────────────────────────────────

  /// Handles a calculator keypad press, updating expression and history preview.
  void onKeyPressed(String key) {
    if (key == 'OK') return;

    if (key == '=') {
      final snapshot = state.amountExpression;
      final result = MathEvaluator.evaluate(snapshot);
      if (result != null && result != snapshot) {
        state = state.copyWith(amountExpression: result, historyExpression: () => null);
      }
      return;
    }

    final newExpression = MathEvaluator.handleKeyPress(state.amountExpression, key);

    String? history;
    if (newExpression != state.amountExpression && MathEvaluator.hasUnresolvedOperator(newExpression)) {
      history = MathEvaluator.evaluate(newExpression);
    }

    state = state.copyWith(amountExpression: newExpression, historyExpression: () => history);
  }

  // ─── Save ──────────────────────────────────────────────────────────────────

  /// Saves the transaction as either a simple or split transaction.
  Future<void> save() async {
    final link = ref.keepAlive();
    try {
      final isSplit = state.splitItems != null;

      if (isSplit) {
        await _handleSplitSave();
      } else {
        await _handleSimpleSave();
      }
    } finally {
      link.close();
    }
  }

  Future<void> _handleSimpleSave() async {
    var rawExpr = state.amountExpression;
    if (MathEvaluator.hasUnresolvedOperator(rawExpr)) {
      rawExpr = MathEvaluator.evaluate(rawExpr) ?? rawExpr;
    }
    final amount = rawExpr.toMinorUnits(precision: args.precision);
    if (amount <= 0) return;
    final catId = state.type == TransactionType.transfer ? state.destinationAccountId : state.categoryId;
    if (state.type == TransactionType.transfer && catId == null) return;
    if (state.accountId == null) return;

    state = state.copyWith(isLoading: true, isSuccess: false);

    try {
      final Result<TransactionModel, Failure> result;

      if (state.type == TransactionType.transfer) {
        if (args.initialTransaction != null) {
          result = await ref
              .read(updateTransactionUseCaseProvider)
              .execute(
                args.initialTransaction!,
                type: state.type,
                accountId: state.accountId!,
                destinationAccountId: catId,
                amount: amount,
                note: state.note.isNotEmpty ? state.note : null,
                transactionDate: nowAsLocalDateTime(state.date),
              );
        } else {
          result = await ref
              .read(transferFundsUseCaseProvider)
              .execute(
                amount: amount,
                sourceAccountId: state.accountId!,
                destinationAccountId: catId!, // Reusing categoryId as destination for transfer
                note: state.note.isNotEmpty ? state.note : null,
                transactionDate: nowAsLocalDateTime(state.date),
              );
        }
      } else {
        if (args.initialTransaction != null) {
          result = await ref
              .read(updateTransactionUseCaseProvider)
              .execute(
                args.initialTransaction!,
                amount: amount,
                type: state.type,
                accountId: state.accountId!,
                categoryId: catId,
                note: state.note.isNotEmpty ? state.note : null,
                transactionDate: nowAsLocalDateTime(state.date),
                allocation: state.allocation,
              );
        } else {
          result = await ref
              .read(createTransactionUseCaseProvider)
              .execute(
                amount: amount,
                type: state.type,
                accountId: state.accountId!,
                categoryId: catId,
                note: state.note.isNotEmpty ? state.note : null,
                transactionDate: nowAsLocalDateTime(state.date),
                allocation: state.allocation,
              );
        }
      }

      if (!ref.mounted) return;

      result.fold(
        (success) {
          state = state.copyWith(isLoading: false, isSuccess: true);
          if (state.type == TransactionType.expense) {
            ref.read(budgetAlertServiceProvider).checkAlerts();
          }
        },
        (failure) {
          state = state.copyWith(isLoading: false, error: () => failure.message);
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: e.toString);
    }
  }

  Future<void> _handleSplitSave() async {
    final items = state.splitItems;
    if (items == null || items.length < 2) return;
    if (items.any((e) => e.amount <= 0)) return;
    if (state.accountId == null) return;

    state = state.copyWith(isLoading: true, isSuccess: false);

    try {
      final splitData = items
          .map((e) => (id: e.id, categoryId: e.categoryId, amount: e.amount, note: e.note, allocation: e.allocation))
          .toList();

      final Result<TransactionModel, Failure> result;

      if (args.initialTransaction != null) {
        result = await ref
            .read(updateTransactionUseCaseProvider)
            .execute(
              args.initialTransaction!,
              type: state.type,
              accountId: state.accountId!,
              transactionDate: nowAsLocalDateTime(state.date),
              note: state.note.isNotEmpty ? state.note : null,
              splitItems: splitData,
            );
      } else {
        result = await ref
            .read(createTransactionUseCaseProvider)
            .execute(
              amount: 0, // amount is ignored when splitItems is provided
              type: state.type,
              accountId: state.accountId!,
              transactionDate: nowAsLocalDateTime(state.date),
              note: state.note.isNotEmpty ? state.note : null,
              splitItems: items
                  .map((e) => (categoryId: e.categoryId, amount: e.amount, note: e.note, allocation: e.allocation))
                  .toList(),
            );
      }

      if (!ref.mounted) return;

      result.fold(
        (success) {
          state = state.copyWith(isLoading: false, isSuccess: true);
          if (state.type == TransactionType.expense) {
            ref.read(budgetAlertServiceProvider).checkAlerts();
          }
        },
        (failure) {
          state = state.copyWith(isLoading: false, error: () => failure.message);
        },
      );
    } on Exception catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoading: false, error: e.toString);
    }
  }
}
