import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/reports/domain/services/report_analytics_service.dart';
import 'package:poka_ce/features/reports/presentation/controllers/report_notifier.dart';
import 'package:poka_ce/features/reports/presentation/widgets/report_category_chart.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Widget wrap(ReportData data, {bool isBalanceVisible = true, void Function(ReportCategoryItem, bool)? onCategoryTap}) {
    return ProviderScope(
      overrides: [
        reportProvider.overrideWithValue(ReportState(isLoading: false, data: data)),
        balanceVisibilityProvider.overrideWithValue(isBalanceVisible),
      ],
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ReportCategoryChart(onCategoryTap: onCategoryTap),
            ),
          ),
        ),
      ),
    );
  }

  ReportCategoryItem item(String name, String color, double amount, double ratio, {String? categoryId}) =>
      ReportCategoryItem(categoryId: categoryId, name: name, color: color, amount: amount, ratio: ratio, txCount: 1);

  group('ReportCategoryChart', () {
    testWidgets('shows no data when expense list is empty', (tester) async {
      await tester.pumpWidget(wrap(const ReportData()));
      await tester.pumpAndSettle();

      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('No data for this period'), findsOneWidget);
    });

    testWidgets('renders ranked expense items with legend percentages', (tester) async {
      final data = ReportData(
        expenseCategoryItems: [item('Food', '#FF0000', 500, 0.5), item('Transport', '#00FF00', 300, 0.3)],
      );
      await tester.pumpWidget(wrap(data));
      await tester.pumpAndSettle();

      expect(find.text('Food'), findsWidgets);
      expect(find.text('Transport'), findsWidgets);
      expect(find.text('50.0%'), findsWidgets);
      expect(find.text('30.0%'), findsWidgets);
      expect(find.text('500'), findsOneWidget);
      expect(find.text('300'), findsOneWidget);
    });

    testWidgets('obscures category amounts when balance visibility is false', (tester) async {
      final data = ReportData(
        expenseCategoryItems: [item('Food', '#FF0000', 500, 0.5), item('Transport', '#00FF00', 300, 0.3)],
      );
      await tester.pumpWidget(wrap(data, isBalanceVisible: false));
      await tester.pumpAndSettle();

      expect(find.text('••••••'), findsWidgets);
      expect(find.text('500'), findsNothing);
      expect(find.text('300'), findsNothing);
    });

    testWidgets('tapping Income tab switches to income items', (tester) async {
      final data = ReportData(
        expenseCategoryItems: [item('Food', '#FF0000', 500, 1.0)],
        incomeCategoryItems: [item('Salary', '#0000FF', 1000, 1.0)],
      );
      await tester.pumpWidget(wrap(data));
      await tester.pumpAndSettle();

      expect(find.text('Food'), findsWidgets);

      await tester.tap(find.text('Income'));
      await tester.pumpAndSettle();

      expect(find.text('Salary'), findsWidgets);
      expect(find.text('1.0K'), findsOneWidget);
    });

    testWidgets('collapses items beyond top 5 into an Other row', (tester) async {
      final data = ReportData(
        expenseCategoryItems: [
          item('A', '#FF0000', 100, 0.1),
          item('B', '#FF0000', 100, 0.1),
          item('C', '#FF0000', 100, 0.1),
          item('D', '#FF0000', 100, 0.1),
          item('E', '#FF0000', 100, 0.1),
          item('F', '#FF0000', 100, 0.1),
        ],
      );
      await tester.pumpWidget(wrap(data));
      await tester.pumpAndSettle();

      expect(find.text('Other'), findsWidgets);
      expect(find.text('F'), findsNothing);
    });

    testWidgets('invokes the host callback for a category row', (tester) async {
      ReportCategoryItem? tapped;
      bool? tappedIsExpense;
      final data = ReportData(expenseCategoryItems: [item('Food', '#FF0000', 500, 1.0, categoryId: 'c1')]);
      await tester.pumpWidget(
        wrap(
          data,
          onCategoryTap: (item, isExpense) {
            tapped = item;
            tappedIsExpense = isExpense;
          },
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Food').last);
      await tester.pump();

      expect(tapped?.categoryId, 'c1');
      expect(tappedIsExpense, true);
    });

    testWidgets('does not invoke the callback for the aggregated Other row', (tester) async {
      var taps = 0;
      final data = ReportData(
        expenseCategoryItems: [
          item('A', '#FF0000', 100, 0.1, categoryId: 'c1'),
          item('B', '#FF0000', 100, 0.1, categoryId: 'c2'),
          item('C', '#FF0000', 100, 0.1, categoryId: 'c3'),
          item('D', '#FF0000', 100, 0.1, categoryId: 'c4'),
          item('E', '#FF0000', 100, 0.1, categoryId: 'c5'),
          item('F', '#FF0000', 100, 0.1, categoryId: 'c6'),
        ],
      );
      await tester.pumpWidget(wrap(data, onCategoryTap: (_, __) => taps++));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Other').last);
      await tester.pump();

      expect(taps, 0);
    });

    testWidgets('handles invalid hex color without crashing', (tester) async {
      final data = ReportData(expenseCategoryItems: [item('Broken', 'not-a-color', 250, 1.0)]);
      await tester.pumpWidget(wrap(data));
      await tester.pumpAndSettle();

      expect(find.text('Broken'), findsWidgets);
      expect(find.text('100.0%'), findsWidgets);
    });
  });
}
