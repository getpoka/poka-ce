import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_heat_palette.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// Full-width month grid where every day is tinted by how much was spent on it.
///
/// Built from ForUI primitives instead of [FCalendar] because [FCalendar] uses a fixed day size and
/// cannot show amounts or stretch to the card width.
class CalendarMonthGrid extends ConsumerWidget {
  /// Creates a [CalendarMonthGrid].
  const new({required this.month, required this.selectedDate, required this.onSelect, super.key});

  /// Day summaries for the visible month.
  final CalendarMonthData month;

  /// Currently selected day.
  final DateTime selectedDate;

  /// Called with the tapped day.
  final ValueChanged<DateTime> onSelect;

  /// Vertical and horizontal gap between day cells.
  static const double gap = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(balanceVisibilityProvider);
    final precision = ref.watch(settingsProvider).settings?.baseCurrency?.precision ?? 0;

    final leading = CalendarAnalyticsService.leadingBlankDays(month.month);
    final totalCells = leading + month.days.length;
    final rows = (totalCells / DateTime.daysPerWeek).ceil();
    final today = todayAsLocalDate(DateTime.now());
    final selectedKey = todayAsLocalDate(selectedDate);

    return FCard(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _WeekdayHeader(),
            const SizedBox(height: 8),
            for (var row = 0; row < rows; row++) ...[
              if (row > 0) const SizedBox(height: gap),
              Row(
                children: [
                  for (var col = 0; col < DateTime.daysPerWeek; col++) ...[
                    if (col > 0) const SizedBox(width: gap),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          final index = row * DateTime.daysPerWeek + col - leading;
                          if (index < 0 || index >= month.days.length) {
                            return const SizedBox(height: CalendarDayCell.height);
                          }
                          final day = month.days[index];
                          return CalendarDayCell(
                            key: ValueKey('calendar_day_${day.date}'),
                            day: day,
                            isToday: day.date == today,
                            isSelected: day.date == selectedKey,
                            isFuture: day.date.compareTo(today) > 0,
                            amountLabel: day.expense > 0
                                ? day.expense.toCompactFormat(precision: precision, isVisible: isVisible)
                                : null,
                            onTap: () => onSelect(CalendarAnalyticsService.parseDate(day.date)),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: 12),
            const Align(alignment: Alignment.centerLeft, child: CalendarHeatLegend(showScheduled: true)),
          ],
        ),
      ),
    );
  }
}

/// Localized, Monday-first weekday initials shown above the grid.
class _WeekdayHeader extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final format = DateFormat.E(LocaleSettings.currentLocale.languageCode);
    // 2024-01-01 is a Monday.
    final labels = [for (var i = 0; i < DateTime.daysPerWeek; i++) format.format(DateTime(2024, 1, 1 + i))];

    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0) const SizedBox(width: CalendarMonthGrid.gap),
          Expanded(
            child: Text(
              labels[i],
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: theme.typography.caption.copyWith(color: theme.colors.mutedForeground),
            ),
          ),
        ],
      ],
    );
  }
}

/// One day of the month grid: heat-tinted background, day number, compact spending and a scheduled dot.
class CalendarDayCell extends StatelessWidget {
  /// Creates a [CalendarDayCell].
  const new({
    required this.day,
    required this.isToday,
    required this.isSelected,
    required this.isFuture,
    required this.onTap,
    this.amountLabel,
    super.key,
  });

  /// Fixed cell height so every row lines up whether or not it shows an amount.
  static const double height = 48;

  /// Summary for this day.
  final CalendarDaySummary day;

  /// Whether this is today.
  final bool isToday;

  /// Whether this day is selected.
  final bool isSelected;

  /// Whether this day lies after today.
  final bool isFuture;

  /// Compact expense label, or `null` when nothing was spent.
  final String? amountLabel;

  /// Selects this day.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final intensity = day.intensity;
    final dayNumber = int.parse(day.date.substring(8, 10));

    final numberColor = isToday && intensity < 3
        ? theme.colors.primary
        : (isFuture ? theme.colors.mutedForeground : CalendarHeatPalette.foreground(theme, intensity));

    final borderColor = isSelected
        ? theme.colors.primary
        : (isToday ? theme.colors.primary.withValues(alpha: 0.4) : Colors.transparent);

    return FTappable(
      onPress: onTap,
      semanticsLabel: day.date,
      builder: (context, states, child) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: height,
        decoration: BoxDecoration(
          color: CalendarHeatPalette.background(theme, intensity),
          borderRadius: theme.style.borderRadius.sm,
          border: Border.all(color: borderColor, width: 1.5),
        ),
        child: child,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$dayNumber',
                    style: theme.typography.bodySecondary.copyWith(
                      color: numberColor,
                      fontWeight: isToday || isSelected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                  if (amountLabel != null)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        amountLabel!,
                        maxLines: 1,
                        style: theme.typography.labelBadge.copyWith(
                          color: CalendarHeatPalette.mutedForeground(theme, intensity),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (day.scheduledCount > 0)
            Positioned(
              top: 4,
              right: 4,
              child: CalendarScheduledDot(
                key: ValueKey('calendar_scheduled_${day.date}'),
                color: intensity >= 3 ? CalendarHeatPalette.foreground(theme, intensity) : theme.colors.app.warning,
              ),
            ),
        ],
      ),
    );
  }
}
