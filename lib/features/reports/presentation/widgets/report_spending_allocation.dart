import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/reports/presentation/controllers/report_notifier.dart';
import 'package:poka_ce/features/reports/presentation/widgets/allocation_row_tile.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_empty_view.dart';
import 'package:poka_ce/theme/theme.dart';

/// 50/30/20 rule spending allocation (Need / Want / Save).
/// Section label lives OUTSIDE this card on the parent page.
class ReportSpendingAllocation extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final state = ref.watch(reportProvider);
    final isBalanceVisible = ref.watch(balanceVisibilityProvider);
    final precision = ref.watch(settingsProvider).settings?.baseCurrency?.precision ?? 0;
    final alloc = state.data.budgetAllocation;
    final t = context.t.reports;

    final hasData = alloc.total > 0;
    final needColor = theme.colors.primary;
    final wantColor = theme.colors.app.warning;
    final savingColor = theme.colors.app.success;

    if (!hasData) {
      return PokaEmptyView(icon: FPhosphorIcons.chartPieSlice, title: t.noData, subtitle: t.noExpenseDataDesc);
    }

    return FCard(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Rule badge & Total ─────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${t.total}: ${alloc.total.toCompactFormat(precision: precision, isVisible: isBalanceVisible)}',
                  style: theme.typography.bodySecondary.copyWith(fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: theme.colors.muted,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: theme.colors.border.withValues(alpha: 0.5)),
                  ),
                  child: Text(
                    t.rule503020,
                    style: theme.typography.bodySecondary.copyWith(color: theme.colors.mutedForeground),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ── Stacked Horizontal Bar ─────────────────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                height: 12,
                child: Row(
                  children: [
                    if (alloc.needRatio > 0)
                      Expanded(
                        flex: (alloc.needRatio * 1000).toInt(),
                        child: Container(color: needColor),
                      ),
                    if (alloc.wantRatio > 0)
                      Expanded(
                        flex: (alloc.wantRatio * 1000).toInt(),
                        child: Container(color: wantColor),
                      ),
                    if (alloc.savingRatio > 0)
                      Expanded(
                        flex: (alloc.savingRatio * 1000).toInt(),
                        child: Container(color: savingColor),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Allocation rows ─────────────────────────────────────
            Column(
              children: [
                AllocationRowTile(
                  label: t.needs,
                  hint: t.percent50,
                  amount: alloc.need,
                  color: needColor,
                  ratio: alloc.needRatio,
                ),
                const SizedBox(height: 10),
                AllocationRowTile(
                  label: t.wants,
                  hint: t.percent30,
                  amount: alloc.want,
                  color: wantColor,
                  ratio: alloc.wantRatio,
                ),
                const SizedBox(height: 10),
                AllocationRowTile(
                  label: t.savings,
                  hint: t.percent20,
                  amount: alloc.saving,
                  color: savingColor,
                  ratio: alloc.savingRatio,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
