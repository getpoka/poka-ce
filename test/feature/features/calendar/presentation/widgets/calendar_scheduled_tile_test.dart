import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/calendar/domain/calendar_models.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_scheduled_tile.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../calendar_test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  testWidgets('recurring item shows its title and period and opens the schedule', (tester) async {
    await tester.pumpWidget(
      calendarTestApp(
        const CalendarScheduledTile(
          item: CalendarScheduledItem(
            sourceId: 'r1',
            kind: CalendarScheduledKind.recurring,
            date: '2025-03-01',
            amount: 1000,
            type: TransactionType.expense,
            title: 'Rent',
            period: RecurringPeriod.monthly,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Rent'), findsOneWidget);
    expect(find.text('Recurring · Monthly'), findsOneWidget);

    await tester.tap(find.text('Rent'));
    await tester.pumpAndSettle();
    expect(find.text('recurring:r1'), findsOneWidget);
  });

  testWidgets('recurring item without a note falls back to its category name', (tester) async {
    await tester.pumpWidget(
      calendarTestApp(
        CalendarScheduledTile(
          item: const CalendarScheduledItem(
            sourceId: 'r1',
            kind: CalendarScheduledKind.recurring,
            date: '2025-03-01',
            amount: 1000,
            type: TransactionType.expense,
            categoryId: 'c1',
            period: RecurringPeriod.weekly,
          ),
          category: CategoryModel(
            id: 'c1',
            name: 'Groceries',
            type: CategoryType.expense,
            createdAt: DateTime.utc(2025),
            updatedAt: DateTime.utc(2025),
            color: '#FF0000',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Groceries'), findsOneWidget);
    expect(find.text('Recurring · Weekly'), findsOneWidget);
  });

  testWidgets('debt and loan items show their due label and open the debt', (tester) async {
    await tester.pumpWidget(
      calendarTestApp(
        const Column(
          children: [
            CalendarScheduledTile(
              item: CalendarScheduledItem(
                sourceId: 'd1',
                kind: CalendarScheduledKind.debt,
                date: '2025-03-01',
                amount: 500,
                type: TransactionType.expense,
                title: 'Budi',
                debtType: DebtType.debt,
              ),
            ),
            CalendarScheduledTile(
              item: CalendarScheduledItem(
                sourceId: 'd2',
                kind: CalendarScheduledKind.debt,
                date: '2025-03-01',
                amount: 500,
                type: TransactionType.income,
                title: 'Sari',
                debtType: DebtType.loan,
              ),
            ),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Debt payment due'), findsOneWidget);
    expect(find.text('Loan repayment due'), findsOneWidget);

    await tester.tap(find.text('Sari'));
    await tester.pumpAndSettle();
    expect(find.text('debt:d2'), findsOneWidget);
  });
}
