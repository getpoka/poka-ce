import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/spending_heatmap_provider.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_heat_palette.dart';
import 'package:poka_ce/features/reports/presentation/widgets/report_spending_heatmap.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../../calendar/calendar_test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  final data = CalendarAnalyticsService.buildYear([
    TransactionModel(
      id: 't1',
      accountId: 'a1',
      type: TransactionType.expense,
      amount: 500,
      transactionDate: '2025-03-11T10:00:00',
      createdAt: DateTime.utc(2025),
      updatedAt: DateTime.utc(2025),
    ),
  ], DateTime(2025, 3, 12));

  Widget build() => calendarTestApp(
    const SingleChildScrollView(child: ReportSpendingHeatmap()),
    overrides: [spendingHeatmapProvider.overrideWithValue(data)],
  );

  testWidgets('renders a year of days with the summary, labels and legend', (tester) async {
    await tester.pumpWidget(build());
    await tester.pumpAndSettle();

    expect(find.text('1 spending days'), findsOneWidget);
    expect(find.text('Last 12 months · tap a day for details'), findsOneWidget);
    expect(find.text('Mon'), findsOneWidget);
    expect(find.text('Mar'), findsWidgets);
    expect(find.byType(CalendarHeatLegend), findsOneWidget);
    expect(find.byKey(const ValueKey('heatmap_day_2025-03-12')), findsOneWidget);
    expect(find.byKey(const ValueKey('heatmap_day_2024-03-11')), findsOneWidget);
  });

  testWidgets('opens the tapped day in the calendar', (tester) async {
    await tester.pumpWidget(build());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('heatmap_day_2025-03-11')));
    await tester.pumpAndSettle();
    expect(find.text('calendar:2025-03-11'), findsOneWidget);
  });

  testWidgets('opens the calendar from the header link', (tester) async {
    await tester.pumpWidget(build());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('heatmap_open_calendar')));
    await tester.pumpAndSettle();
    expect(find.text('calendar:'), findsOneWidget);
  });
}
