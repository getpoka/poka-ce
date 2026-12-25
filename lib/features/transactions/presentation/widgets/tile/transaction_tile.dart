import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/providers/use_case_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/extensions/datetime_extension.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/core/utils/icon_util.dart';
import 'package:poka_ce/features/accounts/domain/account_model.dart';
import 'package:poka_ce/features/accounts/presentation/controllers/account_list_notifier.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/categories/presentation/controllers/category_list_notifier.dart';
import 'package:poka_ce/features/transactions/domain/split_item.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_item_extra_builder_provider.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/split/transaction_split_item_form_sheet.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/tile/transaction_tile_content.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/tile/transaction_tile_icon.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_slidable_action.dart';
import 'package:poka_ce/theme/theme.dart';

/// A compact tile displaying a single transaction's details,
/// using category color/icon for the visual prefix badge.
class RecentTransactionTile extends HookConsumerWidget with FTileMixin {
  /// Creates a [RecentTransactionTile].
  const new({
    required this.transaction,
    required this.isBalanceVisible,
    this.categoriesById,
    this.category,
    this.account,
    this.currencySymbol,
    this.precision,
    this.isFirst = false,
    this.isLast = false,
    this.isSubItem = false,
    this.onTap,
    this.onEdit,
    this.onRecordAgain,
    this.onDelete,
    super.key,
  });

  final TransactionModel transaction;
  final bool isBalanceVisible;

  final Map<String, CategoryModel>? categoriesById;

  /// Resolved category for this transaction's first item (or null).
  final CategoryModel? category;

  /// Resolved account for this transaction.
  final AccountModel? account;

  /// Optional explicit currency symbol.
  final String? currencySymbol;

  /// Optional explicit minor unit precision.
  final int? precision;

  final bool isFirst;
  final bool isLast;
  final bool isSubItem;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;

  /// Starts a new transaction with the details of this one.
  final VoidCallback? onRecordAgain;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final isExpanded = useState(false);
    final hasMultipleItems = transaction.items.length >= 2;
    final updateTransaction = ref.watch(updateTransactionUseCaseProvider);

    Future<void> handleEditItem(int index) async {
      final oldItem = transaction.items[index];
      final splitItem = SplitItem(
        id: oldItem.id,
        categoryId: oldItem.categoryId,
        amount: oldItem.amount,
        note: oldItem.note,
        allocation: oldItem.allocation,
      );

      final updatedSplit = await TransactionSplitItemFormSheet.show(
        context,
        transactionType: transaction.type,
        initialItem: splitItem,
        currencySymbol: currencySymbol,
        precision: precision,
      );

      if (updatedSplit == null) return;

      final newItems = List<TransactionItemModel>.from(transaction.items);
      newItems[index] = oldItem.copyWith(
        id: updatedSplit.id ?? oldItem.id,
        categoryId: updatedSplit.categoryId,
        amount: updatedSplit.amount,
        note: updatedSplit.note,
        allocation: updatedSplit.allocation,
      );

      await updateTransaction.execute(
        transaction,
        type: transaction.type,
        accountId: transaction.accountId,
        destinationAccountId: transaction.destinationAccountId,
        transactionDate: transaction.transactionDate,
        note: transaction.note,
        splitItems: newItems
            .map((i) => (id: i.id, categoryId: i.categoryId, amount: i.amount, note: i.note, allocation: i.allocation))
            .toList(),
      );
    }

    Future<void> handleRemoveItem(int index) async {
      if (transaction.items.length <= 1) return;

      final newItems = List<TransactionItemModel>.from(transaction.items)..removeAt(index);

      await updateTransaction.execute(
        transaction,
        type: transaction.type,
        accountId: transaction.accountId,
        destinationAccountId: transaction.destinationAccountId,
        transactionDate: transaction.transactionDate,
        note: transaction.note,
        splitItems: newItems
            .map((i) => (id: i.id, categoryId: i.categoryId, amount: i.amount, note: i.note, allocation: i.allocation))
            .toList(),
      );
    }

    void handleTap() {
      if (hasMultipleItems) {
        isExpanded.value = !isExpanded.value;
      } else {
        onTap?.call();
      }
    }

    final effectiveCategoriesById =
        categoriesById ??
        ref
            .watch(categoryListProvider)
            .value
            ?.fold<Map<String, CategoryModel>>(<String, CategoryModel>{}, (map, c) => map..[c.id] = c) ??
        <String, CategoryModel>{};

    final firstItem = transaction.items.firstOrNull;
    final resolvedCategory =
        category ??
        (!isSubItem && firstItem?.categoryId != null ? effectiveCategoriesById[firstItem!.categoryId] : null);

    final isDebtLinked = transaction.debtId != null;

    // ── Category icon + color ──────────────────────────────────────────────
    var catColor =
        resolvedCategory?.color?.toColor() ??
        (isDebtLinked
            ? (transaction.type == TransactionType.expense ? theme.colors.app.expense : theme.colors.app.income)
            : theme.colors.primary);
    var catIcon = isDebtLinked && resolvedCategory == null
        ? FPhosphorIcons.handshake
        : IconUtil.getIcon(resolvedCategory?.icon);

    // ── Category label ─────────────────────────────────────────────────────
    var catLabel =
        resolvedCategory?.name ??
        (transaction.type == TransactionType.transfer
            ? t.transactions.transfer
            : (isDebtLinked
                  ? (transaction.type == TransactionType.expense ? t.debts.debtTypeDebt : t.debts.debtTypeLoan)
                  : t.common.uncategorized));

    IconData? subCatIcon;
    Color? subCatColor;

    if (resolvedCategory?.parentId != null && effectiveCategoriesById.isNotEmpty) {
      final parentCat = effectiveCategoriesById[resolvedCategory!.parentId!];
      if (parentCat != null) {
        catLabel = resolvedCategory.name;
        // Prefix gets the SUB category icon
        catIcon = IconUtil.getIcon(resolvedCategory.icon);
        catColor = resolvedCategory.color?.toColor() ?? theme.colors.primary;
        // Sub badge gets the PARENT category icon
        subCatIcon = IconUtil.getIcon(parentCat.icon);
        subCatColor = parentCat.color?.toColor() ?? theme.colors.primary;
      }
    }

    // ── Account label + icon + color ───────────────────────────────────────
    final accLabel = isSubItem ? null : (account?.name ?? t.common.unknown);
    final accIcon = isSubItem ? null : IconUtil.getIcon(account?.icon);
    final accColor = isSubItem ? null : (account?.color?.toColor() ?? theme.colors.primary);

    final destId = transaction.destinationAccountId;
    final destAccount = transaction.type == TransactionType.transfer && destId != null
        ? ref.watch(accountMapProvider.select((m) => m[destId]))
        : null;

    final destAccLabel = destAccount?.name;
    final destAccColor = destAccount?.color?.toColor() ?? theme.colors.primary;

    // ── Time / Meta slot ───────────────────────────────────────────────────
    final timeStr = isSubItem ? null : transaction.transactionDate.toFormattedTime();
    final timeBuilder = ref.watch(transactionTimeBuilderProvider);
    final timeWidget = isSubItem || timeStr == null
        ? null
        : (timeBuilder?.call(context, transaction, timeStr) ??
              Text(timeStr, style: theme.typography.caption.copyWith(color: theme.colors.mutedForeground)));

    // ── Amount slot ────────────────────────────────────────────────────────
    // amountBuilder is used for both parent tiles and sub-items so that PE
    // can render the native account currency instead of the base-currency
    // display that PokaAmountText defaults to.
    final amountBuilder = ref.watch(transactionAmountBuilderProvider);
    final customAmountWidget = amountBuilder?.call(context, transaction, isBalanceVisible: isBalanceVisible);

    final Widget baseTile = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: handleTap,
      child: FTile(
        enabled: true,
        prefix: TransactionTileIcon(
          catColor: catColor,
          catIcon: catIcon,
          subCatIcon: subCatIcon,
          subCatColor: subCatColor,
          isGroup: hasMultipleItems,
          isExpanded: isExpanded.value,
          isSmall: isSubItem,
        ),
        title: TransactionTileContent(
          catLabel: catLabel,
          catColor: catColor,
          hasMultipleItems: hasMultipleItems,
          itemCount: transaction.items.length,
          amount: transaction.amount,
          type: transaction.type,
          currencySymbol: currencySymbol,
          precision: precision,
          isBalanceVisible: isBalanceVisible,
          accLabel: accLabel,
          accIcon: accIcon,
          accColor: accColor,
          destAccLabel: destAccLabel,
          destAccColor: destAccColor,
          isTransfer: transaction.type == TransactionType.transfer,
          timeWidget: timeWidget,
          customAmountWidget: customAmountWidget,
          note: !hasMultipleItems ? (transaction.items.firstOrNull?.note ?? transaction.note) : transaction.note,
          allocation: !hasMultipleItems ? transaction.items.firstOrNull?.allocation : null,
          hasDebt: transaction.debtId != null,
          isRecurring: transaction.recurringTransactionId != null,
        ),
      ),
    );

    final cardContent = FCard(clipBehavior: Clip.antiAlias, child: baseTile);

    Widget parentWidget = cardContent;

    // A copy of a repayment would not count towards its debt.
    final recordAgain = isDebtLinked ? null : onRecordAgain;
    final endActionCount = (onEdit != null ? 1 : 0) + (recordAgain != null ? 1 : 0);

    if (endActionCount > 0 || onDelete != null) {
      parentWidget = Slidable(
        key: ValueKey(transaction.id),
        startActionPane: onDelete != null
            ? ActionPane(
                motion: const BehindMotion(),
                extentRatio: 0.22,
                children: [
                  PokaSlidableAction(
                    icon: FPhosphorIcons.trash,
                    color: theme.colors.destructive,
                    onPressed: onDelete!,
                    isDestructive: true,
                  ),
                ],
              )
            : null,
        endActionPane: endActionCount > 0
            ? ActionPane(
                motion: const BehindMotion(),
                extentRatio: 0.22 * endActionCount,
                children: [
                  if (recordAgain != null)
                    PokaSlidableAction(
                      icon: FPhosphorIcons.copy,
                      color: theme.colors.primary,
                      onPressed: recordAgain,
                      semanticLabel: t.transactions.recordAgain,
                    ),
                  if (onEdit != null)
                    PokaSlidableAction(
                      icon: FPhosphorIcons.pencilSimple,
                      color: theme.colors.primary,
                      onPressed: onEdit!,
                    ),
                ],
              )
            : null,
        child: cardContent,
      );
    }

    if (!hasMultipleItems) {
      return parentWidget;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        parentWidget,
        FCollapsible(
          value: isExpanded.value ? 1.0 : 0.0,
          child: Container(
            margin: const EdgeInsets.only(left: 16, top: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: transaction.items.asMap().entries.map((entry) {
                final isLast = entry.key == transaction.items.length - 1;
                final item = entry.value;

                final fakeTx = TransactionModel(
                  id: item.id,
                  accountId: transaction.accountId,
                  type: transaction.type,
                  amount: item.amount,
                  transactionDate: transaction.transactionDate,
                  createdAt: item.createdAt,
                  updatedAt: item.updatedAt,
                  destinationAccountId: transaction.destinationAccountId,
                  note: item.note ?? transaction.note,
                  debtId: transaction.debtId,
                  items: [item],
                );

                return Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 8),
                  child: RecentTransactionTile(
                    transaction: fakeTx,
                    isBalanceVisible: isBalanceVisible,
                    categoriesById: effectiveCategoriesById,
                    category: effectiveCategoriesById[item.categoryId],
                    account: account,
                    currencySymbol: currencySymbol,
                    precision: precision,
                    isSubItem: true,
                    onEdit: () => handleEditItem(entry.key),
                    onDelete: () => handleRemoveItem(entry.key),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
