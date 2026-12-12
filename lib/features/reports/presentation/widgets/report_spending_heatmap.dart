import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/router/router.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/spending_heatmap_provider.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_heat_palette.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// GitHub-style heatmap of daily spending over the last 12 months.
///
/// Each column is a week (Monday on top); tapping a day opens it in the spending calendar.
class ReportSpendingHeatmap extends ConsumerWidget {
  /// Creates a [ReportSpendingHeatmap].
  const new({super.key});

  /// Edge length of one day square.
  static const double cellSize = 11;

  /// Gap between day squares.
  static const double cellGap = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = context.theme;
    final data = ref.watch(spendingHeatmapProvider);
    final t = context.t.calendar;

    return FCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.spendingDays(count: data.spendingDays),
                        style: theme.typography.bodyPrimary.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        t.heatmapHint,
                        style: theme.typography.caption.copyWith(color: theme.colors.mutedForeground),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                GestureDetector(
                  key: const ValueKey('heatmap_open_calendar'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => const CalendarRoute().push<void>(context),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(t.openCalendar, style: theme.typography.bodySecondary.copyWith(color: theme.colors.primary)),
                      const SizedBox(width: 2),
                      Icon(FPhosphorIcons.caretRight, size: 12, color: theme.colors.primary),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _HeatmapGrid(data: data),
            const SizedBox(height: 12),
            const Align(alignment: Alignment.centerLeft, child: CalendarHeatLegend()),
          ],
        ),
      ),
    );
  }
}

class _HeatmapGrid extends StatelessWidget {
  const new({required this.data});

  final SpendingHeatmapData data;

  static const double _step = ReportSpendingHeatmap.cellSize + ReportSpendingHeatmap.cellGap;
  static const double _monthLabelHeight = 14;
  static const double _dayLabelWidth = 28;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final locale = LocaleSettings.currentLocale.languageCode;
    final weeks = (data.days.length / DateTime.daysPerWeek).ceil();
    final labelStyle = theme.typography.caption.copyWith(color: theme.colors.mutedForeground);
    const gridHeight = DateTime.daysPerWeek * _step - ReportSpendingHeatmap.cellGap;

    // Weekday labels for Monday, Wednesday and Friday (2024-01-01 is a Monday).
    final weekdayFormat = DateFormat.E(locale);
    final dayLabels = {0: DateTime(2024), 2: DateTime(2024, 1, 3), 4: DateTime(2024, 1, 5)};

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: _dayLabelWidth,
          height: _monthLabelHeight + 4 + gridHeight,
          child: Stack(
            children: [
              for (final entry in dayLabels.entries)
                Positioned(
                  top: _monthLabelHeight + 4 + entry.key * _step,
                  left: 0,
                  right: 0,
                  height: ReportSpendingHeatmap.cellSize,
                  child: Text(
                    weekdayFormat.format(entry.value),
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                    style: labelStyle.copyWith(height: 1),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            // Start scrolled to the most recent weeks.
            reverse: true,
            child: SizedBox(
              width: weeks * _step - ReportSpendingHeatmap.cellGap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: _monthLabelHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        for (final (column, month) in _monthStarts(weeks))
                          Positioned(
                            left: column * _step,
                            child: Text(DateFormat.MMM(locale).format(month), style: labelStyle.copyWith(height: 1)),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (var week = 0; week < weeks; week++) ...[
                        if (week > 0) const SizedBox(width: ReportSpendingHeatmap.cellGap),
                        Column(
                          children: [
                            for (var weekday = 0; weekday < DateTime.daysPerWeek; weekday++) ...[
                              if (weekday > 0) const SizedBox(height: ReportSpendingHeatmap.cellGap),
                              _cell(context, week * DateTime.daysPerWeek + weekday),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _cell(BuildContext context, int index) {
    if (index >= data.days.length) {
      return const SizedBox.square(dimension: ReportSpendingHeatmap.cellSize);
    }
    final day = data.days[index];
    return GestureDetector(
      key: ValueKey('heatmap_day_${day.date}'),
      onTap: () => CalendarRoute(date: day.date).push<void>(context),
      child: Container(
        width: ReportSpendingHeatmap.cellSize,
        height: ReportSpendingHeatmap.cellSize,
        decoration: BoxDecoration(
          color: CalendarHeatPalette.background(context.theme, day.intensity),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  /// Columns where a new month starts, skipping partial months at either edge whose label would not fit.
  List<(int, DateTime)> _monthStarts(int weeks) {
    final result = <(int, DateTime)>[];
    for (var week = 0; week < weeks; week++) {
      final monday = CalendarAnalyticsService.parseDate(data.days[week * DateTime.daysPerWeek].date);
      final previous = week == 0 ? null : monday.subtract(const Duration(days: DateTime.daysPerWeek));
      if (previous == null || previous.month != monday.month) {
        result.add((week, DateTime(monday.year, monday.month)));
      }
    }
    if (result.length > 1 && result[1].$1 - result[0].$1 < 3) result.removeAt(0);
    // A month starting in the last two columns has no room for its label.
    result.removeWhere((entry) => entry.$1 > weeks - 3);
    return result;
  }
}
