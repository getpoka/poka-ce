import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/domain/services/calendar_analytics_service.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_heat_palette.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_month_grid.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../calendar_test_harness.dart';

CalendarMonthData _month() => CalendarAnalyticsService.buildMonth(
  transactions: [
    TransactionModel(
      id: 't1',
      accountId: 'a1',
      type: TransactionType.expense,
      amount: 125000,
      transactionDate: '2025-06-03T10:00:00',
      createdAt: DateTime.utc(2025),
      updatedAt: DateTime.utc(2025),
    ),
  ],
  scheduled: const [
    CalendarScheduledItem(
      sourceId: 'r1',
      kind: CalendarScheduledKind.recurring,
      date: '2025-06-10',
      amount: 10,
      type: TransactionType.expense,
    ),
  ],
  month: DateTime(2025, 6),
  today: DateTime(2025, 6, 20),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  testWidgets('renders a Monday-first grid with amounts, scheduled dots and the legend', (tester) async {
    DateTime? selected;
    await tester.pumpWidget(
      calendarTestApp(
        SingleChildScrollView(
          child: CalendarMonthGrid(month: _month(), selectedDate: DateTime(2025, 6, 3), onSelect: (d) => selected = d),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Mon'), findsOneWidget);
    expect(find.text('Sun'), findsOneWidget);
    expect(find.byType(CalendarDayCell), findsNWidgets(30));
    expect(find.text('125.0K'), findsOneWidget);
    expect(find.byKey(const ValueKey('calendar_scheduled_2025-06-10')), findsOneWidget);
    expect(find.byType(CalendarHeatLegend), findsOneWidget);

    // 1 June 2025 is a Sunday, so it sits in the last column of the first row.
    final first = tester.getTopLeft(find.byKey(const ValueKey('calendar_day_2025-06-01')));
    final second = tester.getTopLeft(find.byKey(const ValueKey('calendar_day_2025-06-02')));
    expect(second.dy, greaterThan(first.dy));

    await tester.tap(find.byKey(const ValueKey('calendar_day_2025-06-15')));
    await tester.pumpAndSettle();
    expect(selected, DateTime(2025, 6, 15));
  });

  testWidgets('masks amounts when balances are hidden', (tester) async {
    await tester.pumpWidget(
      calendarTestApp(
        SingleChildScrollView(
          child: CalendarMonthGrid(month: _month(), selectedDate: DateTime(2025, 6, 3), onSelect: (_) {}),
        ),
        isVisible: false,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('125.0K'), findsNothing);
  });
}
