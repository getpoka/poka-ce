import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/extensions/datetime_extension.dart';
import 'package:poka_ce/features/accounts/domain/account_model.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_scheduled_tile.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/list/transaction_group_sliver.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_empty_view.dart';
import 'package:poka_ce/shared/widgets/poka_section_label.dart';
import 'package:poka_ce/theme/theme.dart';

/// Slivers listing what happened on the selected day (transactions) and what is due on it
/// (recurring occurrences and debt due dates).
class CalendarDayDetails extends ConsumerWidget {
  /// Creates a [CalendarDayDetails].
  const new({required this.state, super.key});

  /// Calendar state holding the selected day's transactions and scheduled items.
  final CalendarState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesById =
        ref.watch(categoriesStreamProvider).value?.fold<Map<String, CategoryModel>>({}, (map, c) => map..[c.id] = c) ??
        const {};
    final accountsById =
        ref.watch(accountsStreamProvider).value?.fold<Map<String, AccountModel>>({}, (map, a) => map..[a.id] = a) ??
        const {};

    final hasTransactions = state.dayTransactions.isNotEmpty;
    final hasScheduled = state.dayScheduled.isNotEmpty;

    return SliverMainAxisGroup(
      slivers: [
        if (hasTransactions)
          TransactionGroupSliver(
            transactions: state.dayTransactions,
            categoriesById: categoriesById,
            accountsById: accountsById,
          )
        else if (!hasScheduled)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: PokaEmptyView(
                icon: FPhosphorIcons.receipt,
                title: context.t.calendar.noTransactions,
                subtitle: context.t.calendar.nothingRecordedOn(date: state.selectedDate.toRelativeDateString()),
                hasBorder: true,
              ),
            ),
          ),
        if (hasScheduled)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: PokaSectionLabel(title: context.t.calendar.scheduled),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < state.dayScheduled.length; i++) ...[
                    if (i > 0) const SizedBox(height: 8),
                    CalendarScheduledTile(
                      item: state.dayScheduled[i],
                      category: categoriesById[state.dayScheduled[i].categoryId],
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
