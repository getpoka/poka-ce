import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/router/router.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/core/utils/icon_util.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/tile/transaction_tile_icon.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_amount_text.dart';
import 'package:poka_ce/theme/theme.dart';

/// Card for a recurring occurrence or a debt due date that falls on the selected day.
///
/// Tapping opens the recurring schedule or the debt it comes from.
class CalendarScheduledTile extends ConsumerWidget {
  /// Creates a [CalendarScheduledTile].
  const new({required this.item, this.category, super.key});

  /// The scheduled occurrence to show.
  final CalendarScheduledItem item;

  /// Category of a recurring item, when it has one.
  final CategoryModel? category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final isVisible = ref.watch(balanceVisibilityProvider);
    final isDebt = item.kind == CalendarScheduledKind.debt;

    final (Color color, IconData icon) = isDebt
        ? (theme.colors.app.warning, FPhosphorIcons.handshake)
        : (
            category?.color?.toColor() ?? theme.colors.primary,
            category != null ? IconUtil.getIcon(category!.icon) : FPhosphorIcons.repeat,
          );

    final title = isDebt
        ? (item.title ?? '')
        : (item.title?.isNotEmpty == true ? item.title! : (category?.name ?? t.common.uncategorized));

    final subtitle = isDebt
        ? (item.debtType == DebtType.loan ? context.t.calendar.loanDue : context.t.calendar.debtDue)
        : context.t.calendar.recurringLabel(period: _periodLabel(item.period));

    return FCard(
      clipBehavior: Clip.antiAlias,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => isDebt
            ? DebtDetailRoute(item.sourceId).push<void>(context)
            : RecurringDetailRoute(item.sourceId).push<void>(context),
        child: FTile(
          enabled: true,
          prefix: TransactionTileIcon(catColor: color, catIcon: icon),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.typography.bodySecondary.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PokaAmountText(
                    amount: item.amount,
                    type: item.type,
                    isObscured: !isVisible,
                    style: theme.typography.amountTile,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.typography.bodySecondary.copyWith(color: theme.colors.mutedForeground),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _periodLabel(RecurringPeriod? period) => switch (period) {
    RecurringPeriod.daily => t.recurring.periodDaily,
    RecurringPeriod.weekly => t.recurring.periodWeekly,
    RecurringPeriod.monthly => t.recurring.periodMonthly,
    RecurringPeriod.yearly => t.recurring.periodYearly,
    null => '',
  };
}
