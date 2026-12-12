import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/features/calendar/presentation/screens/calendar_page.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_month_grid.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_summary_card.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/categories/presentation/controllers/category_list_notifier.dart';
import 'package:poka_ce/features/debts/domain/debt_model.dart';
import 'package:poka_ce/features/debts/presentation/controllers/debt_list_notifier.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_list_notifier.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../calendar_test_harness.dart';

class _FakeRecurringListNotifier extends RecurringListNotifier {
  @override
  RecurringListState build() => const RecurringListState();
}

class _FakeDebtList extends DebtList {
  @override
  Stream<List<DebtModel>> build() => Stream.value(const []);
}

class _FakeCategoryListNotifier extends CategoryListNotifier {
  @override
  Future<List<CategoryModel>> build() async => const [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  Widget build({String? initialDate, Stream<List<TransactionModel>>? transactions}) => calendarTestApp(
    CalendarPage(initialDate: initialDate),
    overrides: [
      recentTransactionsStreamProvider.overrideWith((ref) => transactions ?? Stream.value(const [])),
      recurringListProvider.overrideWith(_FakeRecurringListNotifier.new),
      debtListProvider.overrideWith(_FakeDebtList.new),
      categoryListProvider.overrideWith(_FakeCategoryListNotifier.new),
    ],
  );

  testWidgets('shows a spinner until transactions load', (tester) async {
    await tester.pumpWidget(build(transactions: const Stream.empty()));
    await tester.pump();

    expect(find.byType(FCircularProgress), findsOneWidget);
  });

  testWidgets('renders the summary, grid and today with no transactions', (tester) async {
    await tester.pumpWidget(build());
    await tester.pumpAndSettle();

    expect(find.text('Spending Calendar'), findsOneWidget);
    expect(find.byType(CalendarSummaryCard), findsOneWidget);
    expect(find.byType(CalendarMonthGrid), findsOneWidget);
    expect(find.byKey(ValueKey('calendar_day_${todayAsLocalDate(DateTime.now())}')), findsOneWidget);
  });

  testWidgets('opens on the requested date and selects tapped days', (tester) async {
    final transaction = TransactionModel(
      id: 't1',
      accountId: 'a1',
      type: TransactionType.expense,
      amount: 500,
      transactionDate: '2024-02-10T10:00:00',
      createdAt: DateTime.utc(2024),
      updatedAt: DateTime.utc(2024),
      note: 'Lunch',
    );
    await tester.pumpWidget(build(initialDate: '2024-02-10', transactions: Stream.value([transaction])));
    await tester.pumpAndSettle();

    expect(find.text('February 2024'), findsOneWidget);
    expect(find.text(t.transactions.backToToday), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('calendar_day_2024-02-11')));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('No transactions'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('No transactions'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('calendar_next_month')),
      -200,
      scrollable: find.byType(Scrollable).first,
    );

    await tester.tap(find.byKey(const ValueKey('calendar_next_month')));
    await tester.pumpAndSettle();
    expect(find.text('March 2024'), findsOneWidget);
  });

  testWidgets('ignores an invalid initial date', (tester) async {
    await tester.pumpWidget(build(initialDate: 'not-a-date'));
    await tester.pumpAndSettle();

    expect(find.byType(CalendarMonthGrid), findsOneWidget);
    expect(find.text(t.transactions.backToToday), findsNothing);
  });
}
