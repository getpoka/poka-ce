import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_amount_text.dart';
import 'package:poka_ce/shared/widgets/poka_hero_card.dart';
import 'package:poka_ce/theme/theme.dart';

/// Hero card summarising the focused month: total spending, income and the average spent per day.
class CalendarSummaryCard extends ConsumerWidget {
  /// Creates a [CalendarSummaryCard].
  const new({required this.state, super.key});

  /// Calendar state whose month totals are shown.
  final CalendarState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final isVisible = ref.watch(balanceVisibilityProvider);
    final month = state.month;
    final monthLabel = DateFormat.yMMM(LocaleSettings.currentLocale.languageCode).format(state.focusedMonth);

    return PokaHeroCard(
      pills: [
        PokaHeroCardPill(icon: FPhosphorIcons.calendar, label: monthLabel),
        PokaHeroCardPill(
          icon: FPhosphorIcons.fire,
          label: context.t.calendar.spendingDays(count: month.spendingDays),
        ),
        if (state.filter.isActive) PokaHeroCardPill(icon: FPhosphorIcons.funnelSimple, label: t.transactions.filtered),
      ],
      trailing: GestureDetector(
        onTap: () => ref.read(balanceVisibilityProvider.notifier).toggle(),
        child: Icon(
          isVisible ? FPhosphorIcons.eye : FPhosphorIcons.eyeClosed,
          color: theme.colors.primaryForeground.withValues(alpha: 0.8),
          size: 20,
        ),
      ),
      title: context.t.calendar.totalSpending,
      amount: PokaAmountText(
        amount: month.totalExpense,
        type: TransactionType.expense,
        style: theme.typography.amountSection.copyWith(color: theme.colors.primaryForeground),
      ),
      leftSubAmount: PokaHeroCardSubAmount(
        label: context.t.calendar.income,
        amount: month.totalIncome,
        icon: FPhosphorIcons.arrowCircleUp,
        type: TransactionType.income,
      ),
      rightSubAmount: PokaHeroCardSubAmount(
        label: context.t.calendar.dailyAverage,
        amount: month.averageDailyExpense,
        icon: FPhosphorIcons.chartLineDown,
        type: TransactionType.expense,
      ),
    );
  }
}
