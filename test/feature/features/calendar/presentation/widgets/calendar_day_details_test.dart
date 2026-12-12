import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/presentation/controllers/calendar_notifier.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_day_details.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_scheduled_tile.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/categories/presentation/controllers/category_list_notifier.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/list/transaction_group_sliver.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_empty_view.dart';

import '../../calendar_test_harness.dart';

class _FakeCategoryListNotifier extends CategoryListNotifier {
  @override
  Future<List<CategoryModel>> build() async => const [];
}

CalendarState _state({
  List<TransactionModel> transactions = const [],
  List<CalendarScheduledItem> scheduled = const [],
}) => CalendarState(
  focusedMonth: DateTime(2025, 3),
  selectedDate: DateTime(2025, 3, 5),
  month: CalendarMonthData(
    month: DateTime(2025, 3),
    days: const [],
    totalIncome: 0,
    totalExpense: 0,
    averageDailyExpense: 0,
    spendingDays: 0,
  ),
  dayTransactions: transactions,
  dayScheduled: scheduled,
  isLoading: false,
);

const _scheduled = CalendarScheduledItem(
  sourceId: 'r1',
  kind: CalendarScheduledKind.recurring,
  date: '2025-03-05',
  amount: 1000,
  type: TransactionType.expense,
  title: 'Internet',
  period: RecurringPeriod.monthly,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  Widget build(CalendarState state) => calendarTestApp(
    CustomScrollView(slivers: [CalendarDayDetails(state: state)]),
    overrides: [categoryListProvider.overrideWith(_FakeCategoryListNotifier.new)],
  );

  testWidgets('shows an empty state when nothing happened or is due', (tester) async {
    await tester.pumpWidget(build(_state()));
    await tester.pumpAndSettle();

    expect(find.byType(PokaEmptyView), findsOneWidget);
    expect(find.text('No transactions'), findsOneWidget);
    expect(find.byType(CalendarScheduledTile), findsNothing);
  });

  testWidgets('lists scheduled items without the empty state', (tester) async {
    await tester.pumpWidget(build(_state(scheduled: [_scheduled])));
    await tester.pumpAndSettle();

    expect(find.byType(PokaEmptyView), findsNothing);
    expect(find.text('SCHEDULED'), findsOneWidget);
    expect(find.text('Internet'), findsOneWidget);
  });

  testWidgets('lists the day transactions with scheduled items below', (tester) async {
    final transaction = TransactionModel(
      id: 't1',
      accountId: 'a1',
      type: TransactionType.expense,
      amount: 500,
      transactionDate: '2025-03-05T10:00:00',
      createdAt: DateTime.utc(2025),
      updatedAt: DateTime.utc(2025),
      note: 'Coffee',
    );
    await tester.pumpWidget(build(_state(transactions: [transaction], scheduled: [_scheduled])));
    await tester.pumpAndSettle();

    expect(find.byType(TransactionGroupSliver), findsOneWidget);
    expect(find.byType(CalendarScheduledTile), findsOneWidget);
    expect(find.byType(PokaEmptyView), findsNothing);
  });
}
