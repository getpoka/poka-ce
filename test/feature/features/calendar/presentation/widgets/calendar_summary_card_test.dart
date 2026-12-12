import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_summary_card.dart';
import 'package:poka_ce/features/transactions/presentation/controllers/transaction_list_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../calendar_test_harness.dart';

CalendarState _state({TransactionFilter filter = const TransactionFilter()}) => CalendarState(
  focusedMonth: DateTime(2025, 3),
  selectedDate: DateTime(2025, 3, 5),
  filter: filter,
  month: CalendarMonthData(
    month: DateTime(2025, 3),
    days: const [],
    totalIncome: 2000,
    totalExpense: 9300,
    averageDailyExpense: 300,
    spendingDays: 12,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  testWidgets('shows month totals and spending days', (tester) async {
    await tester.pumpWidget(calendarTestApp(CalendarSummaryCard(state: _state())));
    await tester.pumpAndSettle();

    expect(find.text('Total spending'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Daily average'), findsOneWidget);
    expect(find.text('12 spending days'), findsOneWidget);
    expect(find.text('Mar 2025'), findsOneWidget);
    expect(find.text('Filtered'), findsNothing);
  });

  testWidgets('shows the filtered pill when a filter is active', (tester) async {
    await tester.pumpWidget(
      calendarTestApp(
        CalendarSummaryCard(
          state: _state(filter: const TransactionFilter(accountIds: {'a1'})),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(t.transactions.filtered), findsOneWidget);
  });
}
