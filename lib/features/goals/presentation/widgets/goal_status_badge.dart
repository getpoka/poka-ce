import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

class GoalStatusBadge extends StatelessWidget {
  const new({required this.label, required this.color, super.key});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: theme.style.borderRadius.sm),
      child: Text(label.toUpperCase(), style: theme.typography.labelBadge.copyWith(color: color)),
    );
  }
}

class GoalDeadlineBadge extends StatelessWidget {
  const new({required this.targetDate, super.key});

  final String targetDate;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final parsed = DateTime.parse(targetDate);
    final now = DateTime.now();
    final todayMidnight = DateTime(now.year, now.month, now.day);
    final targetDateMidnight = DateTime(parsed.year, parsed.month, parsed.day);
    final daysLeft = targetDateMidnight.difference(todayMidnight).inDays;
    final isUrgent = daysLeft <= 30;
    final urgentColor = theme.colors.app.warning;

    final color = isUrgent ? urgentColor : theme.colors.mutedForeground;
    final label = daysLeft <= 0 ? t.common.dueToday : DateFormat.MMMd().format(parsed);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isUrgent ? color.withValues(alpha: 0.12) : theme.colors.muted,
        borderRadius: theme.style.borderRadius.sm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(FPhosphorIcons.calendarBlank, size: 9, color: color),
          const SizedBox(width: 3),
          Text(label.toUpperCase(), style: theme.typography.labelBadge.copyWith(color: color)),
        ],
      ),
    );
  }
}
