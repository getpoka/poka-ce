import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// Month navigator above the calendar grid: previous/next arrows, a month label that opens a date
/// picker, and a "back to today" link when another month is shown.
///
/// Mirrors the date navigator of the transaction list so both screens feel the same.
class CalendarMonthNav extends StatelessWidget {
  /// Creates a [CalendarMonthNav].
  const new({
    required this.focusedMonth,
    required this.selectedDate,
    required this.isCurrentMonth,
    required this.onPrev,
    required this.onNext,
    required this.onJump,
    required this.onToday,
    super.key,
  });

  /// First day of the visible month.
  final DateTime focusedMonth;

  /// Day currently selected, used as the picker's initial value.
  final DateTime selectedDate;

  /// Whether the visible month contains today.
  final bool isCurrentMonth;

  /// Shows the previous month.
  final VoidCallback onPrev;

  /// Shows the next month.
  final VoidCallback onNext;

  /// Selects a date picked from the popover calendar.
  final ValueChanged<DateTime> onJump;

  /// Returns to today.
  final VoidCallback onToday;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final label = DateFormat.yMMMM(LocaleSettings.currentLocale.languageCode).format(focusedMonth);

    return Row(
      children: [
        _NavArrow(key: const ValueKey('calendar_prev_month'), icon: FPhosphorIcons.caretLeft, onTap: onPrev),
        Expanded(
          child: FPopover(
            builder: (context, popoverController, child) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: popoverController.toggle,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: theme.typography.bodyPrimary.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.2),
                    ),
                    if (!isCurrentMonth) ...[
                      const SizedBox(height: 1),
                      GestureDetector(
                        key: const ValueKey('calendar_back_to_today'),
                        onTap: onToday,
                        child: Text(
                          t.transactions.backToToday,
                          style: theme.typography.bodySecondary.copyWith(color: theme.colors.primary),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
            popoverBuilder: (context, popoverController) {
              return FCalendar.grid(
                selectionControl: FDateSelectionControl.managedSingle(
                  initial: selectedDate,
                  onChange: (newDate) {
                    if (newDate != null) onJump(newDate);
                    popoverController.hide();
                  },
                ),
              );
            },
          ),
        ),
        _NavArrow(key: const ValueKey('calendar_next_month'), icon: FPhosphorIcons.caretRight, onTap: onNext),
      ],
    );
  }
}

class _NavArrow extends StatelessWidget {
  const new({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Icon(icon, size: 18, color: context.theme.colors.foreground),
      ),
    );
  }
}
