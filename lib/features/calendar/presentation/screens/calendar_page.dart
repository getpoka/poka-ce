import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_day_details.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_month_grid.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_month_nav.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_summary_card.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/filter/transaction_filter_sheet.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_header.dart';
import 'package:poka_ce/theme/theme.dart';

/// Spending calendar: a month grid tinted by daily spending, with the selected day's transactions and
/// upcoming recurring or debt payments listed underneath.
class CalendarPage extends HookConsumerWidget {
  /// Creates a [CalendarPage]. [initialDate] (`YYYY-MM-DD`) preselects a day, e.g. from the yearly heatmap.
  const new({this.initialDate, super.key});

  /// Day to open on, or `null` for today.
  final String? initialDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calendarProvider);
    final notifier = ref.read(calendarProvider.notifier);
    final theme = context.theme;

    useEffect(() {
      final date = initialDate;
      if (date == null || date.length < 10 || DateTime.tryParse(date.substring(0, 10)) == null) return null;
      Future.microtask(() => notifier.selectDate(CalendarAnalyticsService.parseDate(date)));
      return null;
    }, [initialDate]);

    return FScaffold(
      header: PokaHeader(
        title: context.t.calendar.title,
        showBack: true,
        suffixes: [
          FHeaderAction(
            key: const ValueKey('calendar_filter_button'),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  FPhosphorIcons.funnelSimple,
                  size: 20,
                  color: state.filter.isActive ? theme.colors.primary : theme.colors.foreground,
                ),
                if (state.filter.isActive)
                  Positioned(
                    top: -3,
                    right: -3,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: theme.colors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: theme.colors.background, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
            onPress: () async {
              final result = await TransactionFilterSheet.show(context, current: state.filter);
              if (result != null) notifier.applyFilter(result);
            },
          ),
        ],
      ),
      child: state.isLoading
          ? const Center(child: FCircularProgress())
          : CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(child: CalendarSummaryCard(state: state)),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
                SliverToBoxAdapter(
                  child: CalendarMonthNav(
                    focusedMonth: state.focusedMonth,
                    selectedDate: state.selectedDate,
                    isCurrentMonth: state.isCurrentMonth,
                    onPrev: notifier.previousMonth,
                    onNext: notifier.nextMonth,
                    onJump: notifier.selectDate,
                    onToday: notifier.goToToday,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 12)),
                SliverToBoxAdapter(
                  child: CalendarMonthGrid(
                    month: state.month,
                    selectedDate: state.selectedDate,
                    onSelect: notifier.selectDate,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 20)),
                CalendarDayDetails(state: state),
              ],
            ),
    );
  }
}
