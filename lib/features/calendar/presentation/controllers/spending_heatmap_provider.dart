import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'spending_heatmap_provider.g.dart';

/// Provides the rolling one-year expense heatmap shown on the reports page.
///
/// Recomputes whenever the ledger changes; it ignores the report period selector on purpose so the
/// grid always covers the last 12 months.
@riverpod
SpendingHeatmapData spendingHeatmap(Ref ref) {
  final transactions = ref.watch(recentTransactionsStreamProvider).value ?? const [];
  return CalendarAnalyticsService.buildYear(transactions, DateTime.now());
}
