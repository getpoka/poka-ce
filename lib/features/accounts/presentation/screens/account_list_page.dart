import 'package:flutter_animate/flutter_animate.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/features/accounts/presentation/controllers/account_list_notifier.dart';
import 'package:poka_ce/features/accounts/presentation/widgets/forms/account_form_sheet.dart';
import 'package:poka_ce/features/accounts/presentation/widgets/lists/account_grid.dart';
import 'package:poka_ce/features/accounts/presentation/widgets/lists/account_list_header.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_empty_view.dart';
import 'package:poka_ce/shared/widgets/poka_header.dart';
import 'package:poka_ce/shared/widgets/poka_refreshable.dart';
import 'package:poka_ce/shared/widgets/poka_section_label.dart';
import 'package:poka_ce/theme/theme.dart';

/// Top-level screen displaying all primary accounts.
class AccountListPage extends HookConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regularListState = ref.watch(regularAccountListProvider);
    final metrics = ref.watch(accountMetricsProvider);

    final regularAggregates = regularListState.value?.aggregates ?? [];
    final hasRegularAccounts = regularAggregates.isNotEmpty;

    return FScaffold(
      header: PokaHeader(title: t.accounts.accounts),
      child: PokaRefreshable(
        onLocalRefresh: () async => ref.invalidate(regularAccountListProvider),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: AccountListHeader(metrics: metrics).animateEntrance()),

            if (!hasRegularAccounts)
              SliverFillRemaining(
                hasScrollBody: false,
                child: PokaEmptyViewCentered(
                  icon: FPhosphorIcons.wallet,
                  title: t.accounts.noAccountsYet,
                  subtitle: t.accounts.tapTheButtonBelowToAddYourFirstAccount,
                  actionLabel: t.accounts.addAccount,
                  onAction: () => AccountFormSheet.show(context),
                  actionKey: const Key('account-empty-add-button'),
                ),
              )
            else ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PokaSectionLabel(title: t.accounts.mainAccounts),
                      GestureDetector(
                        key: const Key('account-add-button'),
                        onTap: () => AccountFormSheet.show(context),
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          children: [
                            Icon(FPhosphorIcons.plus, size: 14, color: context.theme.colors.primary),
                            const SizedBox(width: 4),
                            Text(
                              t.accounts.addAccount,
                              style: context.theme.typography.bodySecondary.copyWith(
                                color: context.theme.colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animateEntrance(delay: 80.ms),
                ),
              ),

              SliverToBoxAdapter(
                child: AccountGrid(
                  aggregates: regularAggregates,
                  totalAssets: metrics.totalAssets,
                ).animateEntrance(delay: 120.ms),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Extensions ─────────────────────────────────────────────────────────────

extension EntranceAnimationExt on Widget {
  Widget animateEntrance({Duration delay = Duration.zero}) {
    return animate().fade(duration: 300.ms, delay: delay).slideY(begin: 0.05, end: 0);
  }
}
