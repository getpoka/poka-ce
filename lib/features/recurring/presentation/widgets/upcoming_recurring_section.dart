import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/upcoming_recurring.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_amount_format_provider.dart';
import 'package:poka_ce/features/recurring/presentation/widgets/recurring_next_date_chip.dart';
import 'package:poka_ce/features/recurring/presentation/widgets/recurring_occurrence_sheet.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_amount_text.dart';
import 'package:poka_ce/shared/widgets/poka_icon.dart';
import 'package:poka_ce/shared/widgets/poka_section_label.dart';
import 'package:poka_ce/theme/theme.dart';

/// Scheduled transactions of the next 7 days; tap one to record, adjust or skip it.
///
/// Takes no space when nothing is due.
class UpcomingRecurringSection extends StatelessWidget {
  /// Creates an [UpcomingRecurringSection] from all [recurrings].
  const new({required this.recurrings, this.today, super.key});

  /// All schedules, due or not.
  final List<RecurringTransactionModel> recurrings;

  /// The current day; defaults to the device date.
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final upcoming = upcomingRecurrings(recurrings, today ?? DateTime.now());
    if (upcoming.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PokaSectionLabel(title: t.recurring.next7Days),
          const SizedBox(height: 8),
          FCard(
            child: Column(
              children: [
                for (final (index, recurring) in upcoming.indexed) ...[
                  if (index > 0) SizedBox(height: 1, child: ColoredBox(color: context.theme.colors.border)),
                  _UpcomingRow(key: ValueKey('upcoming-${recurring.id}'), recurring: recurring),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingRow extends ConsumerWidget {
  const new({required this.recurring, super.key});

  final RecurringTransactionModel recurring;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final format = ref.watch(recurringAmountFormatProvider(recurring.accountId));
    final (icon, color) = switch (recurring.type) {
      TransactionType.income => (FPhosphorIcons.arrowDown, theme.colors.app.income),
      TransactionType.expense => (FPhosphorIcons.arrowUp, theme.colors.app.expense),
      TransactionType.transfer => (FPhosphorIcons.arrowsLeftRight, theme.colors.app.transfer),
    };

    return FTappable(
      onPress: () => RecurringOccurrenceSheet.show(context, recurring: recurring),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            PokaIcon(icon: icon, color: color, size: PokaIconSize.small),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recurring.displayName,
                    style: theme.typography.titleCard,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: RecurringNextDateChip(nextDate: recurring.nextDate),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 150),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: PokaAmountText(
                  amount: recurring.amount,
                  type: recurring.type,
                  currencySymbol: format.symbol,
                  precision: format.precision,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
