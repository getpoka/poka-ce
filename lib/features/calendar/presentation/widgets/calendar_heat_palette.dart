import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// Maps a spending intensity level to the expense tint used by the calendar and the yearly heatmap.
class CalendarHeatPalette {
  const new _();

  /// Opacity of the expense fill for intensity levels 1 to [CalendarAnalyticsService.maxIntensity].
  static const List<double> _alphas = [0.16, 0.34, 0.58, 0.86];

  /// Background color for a day with the given [intensity] (0 = no spending).
  static Color background(FThemeData theme, int intensity) {
    if (intensity <= 0) return theme.colors.app.surfaces.sunken;
    final index = intensity.clamp(1, CalendarAnalyticsService.maxIntensity) - 1;
    return theme.colors.app.finance.expenseFill.withValues(alpha: _alphas[index]);
  }

  /// Text color that stays readable on top of [background] for the same [intensity].
  static Color foreground(FThemeData theme, int intensity) =>
      intensity >= 3 ? theme.colors.background : theme.colors.foreground;

  /// Secondary text color (amounts, captions) on top of [background] for the same [intensity].
  static Color mutedForeground(FThemeData theme, int intensity) =>
      intensity >= 3 ? theme.colors.background.withValues(alpha: 0.85) : theme.colors.mutedForeground;
}

/// "Less ▢▢▢▢▢ More" scale explaining the heat colors, optionally followed by a scheduled-item marker.
class CalendarHeatLegend extends StatelessWidget {
  /// Creates a [CalendarHeatLegend].
  const new({this.showScheduled = false, this.swatchSize = 10, super.key});

  /// Whether to append the dot used for recurring and debt due dates.
  final bool showScheduled;

  /// Edge length of each color swatch.
  final double swatchSize;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final labelStyle = theme.typography.caption.copyWith(color: theme.colors.mutedForeground);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(context.t.calendar.less, style: labelStyle),
        const SizedBox(width: 6),
        for (var level = 0; level <= CalendarAnalyticsService.maxIntensity; level++) ...[
          if (level > 0) const SizedBox(width: 3),
          Container(
            width: swatchSize,
            height: swatchSize,
            decoration: BoxDecoration(
              color: CalendarHeatPalette.background(theme, level),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
        const SizedBox(width: 6),
        Text(context.t.calendar.more, style: labelStyle),
        if (showScheduled) ...[
          const SizedBox(width: 14),
          CalendarScheduledDot(color: theme.colors.app.warning),
          const SizedBox(width: 6),
          Text(context.t.calendar.scheduled, style: labelStyle),
        ],
      ],
    );
  }
}

/// Small dot marking a day that has a recurring occurrence or a debt due date.
class CalendarScheduledDot extends StatelessWidget {
  /// Creates a [CalendarScheduledDot].
  const new({required this.color, super.key});

  /// Fill color of the dot.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 5,
      height: 5,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
