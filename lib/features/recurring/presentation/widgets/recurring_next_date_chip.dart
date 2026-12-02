import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

class RecurringNextDateChip extends StatelessWidget {
  const new({required this.nextDate, super.key});

  final String nextDate;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final parsed = DateTime.parse(nextDate);
    final now = DateTime.now();
    final todayMidnight = DateTime(now.year, now.month, now.day);
    final nextDateMidnight = DateTime(parsed.year, parsed.month, parsed.day);
    final daysLeft = nextDateMidnight.difference(todayMidnight).inDays;
    final isOverdue = daysLeft < 0;
    final isDueToday = daysLeft == 0;

    final overdueColor = theme.colors.destructive;
    final todayColor = theme.colors.app.warning;

    final color = isOverdue
        ? overdueColor
        : isDueToday
        ? todayColor
        : theme.colors.mutedForeground;

    final label = isOverdue
        ? t.common.overdue
        : isDueToday
        ? t.common.dueToday
        : t.recurring.nextDateLabel(date: DateFormat.MMMd().format(parsed));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (isOverdue || isDueToday) ? color.withValues(alpha: 0.1) : theme.colors.muted,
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
