import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poka_ce/core/enums.dart';

part 'calendar_models.freezed.dart';

/// Source of an upcoming entry projected onto the spending calendar.
enum CalendarScheduledKind {
  /// An occurrence of an active recurring transaction schedule.
  recurring,

  /// The due date of an active debt or loan.
  debt,
}

/// An upcoming money movement placed on a calendar date (recurring occurrence or debt due date).
///
/// Pure domain object — blind to Drift and the UI layer.
@freezed
abstract class CalendarScheduledItem with _$CalendarScheduledItem {
  const factory({
    /// Identifier of the recurring schedule or debt this item was projected from.
    required String sourceId,

    /// Whether the item comes from a recurring schedule or a debt.
    required CalendarScheduledKind kind,

    /// Calendar date of the occurrence as a LocalDate (`YYYY-MM-DD`).
    required String date,

    /// Amount in minor units.
    required int amount,

    /// Direction of the money movement.
    required TransactionType type,

    /// Category of the recurring schedule, when any.
    String? categoryId,

    /// Free-text label: the recurring note or the debt counterpart's name.
    String? title,

    /// Repeat period for recurring items.
    RecurringPeriod? period,

    /// Debt direction for debt items.
    DebtType? debtType,
  }) = _CalendarScheduledItem;
}

/// Aggregated activity for one calendar date.
@freezed
abstract class CalendarDaySummary with _$CalendarDaySummary {
  const factory({
    /// Calendar date as a LocalDate (`YYYY-MM-DD`).
    required String date,

    /// Total income recorded on the date, in minor units.
    @Default(0) int income,

    /// Total expense recorded on the date, in minor units.
    @Default(0) int expense,

    /// Number of transactions recorded on the date.
    @Default(0) int transactionCount,

    /// Heat level of the date's expense relative to the busiest day in view (0 = none, 4 = highest).
    @Default(0) int intensity,

    /// Number of scheduled items falling on the date.
    @Default(0) int scheduledCount,
  }) = _CalendarDaySummary;
}

/// Computed spending calendar data for a single month.
@freezed
abstract class CalendarMonthData with _$CalendarMonthData {
  const factory({
    /// First day of the month.
    required DateTime month,

    /// One summary per day of the month, in order.
    @Default([]) List<CalendarDaySummary> days,

    /// Total income for the month, in minor units.
    @Default(0) int totalIncome,

    /// Total expense for the month, in minor units.
    @Default(0) int totalExpense,

    /// Average expense per elapsed day of the month, in minor units.
    @Default(0) int averageDailyExpense,

    /// Number of days in the month with at least one expense.
    @Default(0) int spendingDays,
  }) = _CalendarMonthData;
}

/// Computed data for the rolling one-year spending heatmap.
@freezed
abstract class SpendingHeatmapData with _$SpendingHeatmapData {
  const factory({
    /// First date in the grid (always a Monday).
    required DateTime start,

    /// Last date in the grid (today).
    required DateTime end,

    /// One summary per date from [start] to [end], in order.
    @Default([]) List<CalendarDaySummary> days,

    /// Total expense across the window, in minor units.
    @Default(0) int totalExpense,

    /// Number of days in the window with at least one expense.
    @Default(0) int spendingDays,
  }) = _SpendingHeatmapData;
}
