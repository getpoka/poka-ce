import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/reports/domain/services/report_analytics_service.dart';
import 'package:poka_ce/features/reports/presentation/controllers/report_notifier.dart';
import 'package:poka_ce/features/reports/presentation/widgets/report_spending_allocation.dart';
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

import '../../../../../support/fake_settings_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Widget wrap(ReportBudgetAllocation allocation, {bool isBalanceVisible = true, CurrencyModel currency = idr}) {
    return ProviderScope(
      overrides: [
        reportProvider.overrideWithValue(ReportState(isLoading: false, data: ReportData(budgetAllocation: allocation))),
        settingsProvider.overrideWith(() => FakeSettingsNotifier(currency)),
        balanceVisibilityProvider.overrideWithValue(isBalanceVisible),
      ],
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: const Scaffold(
            body: SingleChildScrollView(padding: EdgeInsets.all(16), child: ReportSpendingAllocation()),
          ),
        ),
      ),
    );
  }

  group('ReportSpendingAllocation', () {
    testWidgets('shows empty guidance when there is no allocation data', (tester) async {
      await tester.pumpWidget(wrap(const ReportBudgetAllocation()));
      await tester.pumpAndSettle();

      expect(find.text('No data for this period'), findsOneWidget);
      expect(find.textContaining('Total'), findsNothing);
    });

    testWidgets('renders total and three allocation rows when data exists', (tester) async {
      await tester.pumpWidget(wrap(const ReportBudgetAllocation(need: 500, want: 300, saving: 200)));
      await tester.pumpAndSettle();

      expect(find.textContaining('Total'), findsOneWidget);
      expect(find.text('Needs'), findsOneWidget);
      expect(find.text('Wants'), findsOneWidget);
      expect(find.text('Savings'), findsOneWidget);
      expect(find.text('50%'), findsOneWidget);
      expect(find.text('30%'), findsOneWidget);
      expect(find.text('20%'), findsOneWidget);
      expect(find.text('500'), findsWidgets);
      expect(find.text('300'), findsWidgets);
      expect(find.text('200'), findsWidgets);
    });

    testWidgets('obscures total and row amounts when balance visibility is false', (tester) async {
      await tester.pumpWidget(
        wrap(const ReportBudgetAllocation(need: 500, want: 300, saving: 200), isBalanceVisible: false),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('••••••'), findsWidgets);
      expect(find.text('500'), findsNothing);
      expect(find.text('300'), findsNothing);
      expect(find.text('200'), findsNothing);
    });

    testWidgets('converts cents to dollars in the total and the rows', (tester) async {
      await tester.pumpWidget(
        wrap(const ReportBudgetAllocation(need: 50000, want: 30000, saving: 20000), currency: usd),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('1.0K'), findsOneWidget);
      expect(find.text('500'), findsOneWidget);
      expect(find.text('300'), findsOneWidget);
      expect(find.text('200'), findsOneWidget);
    });
  });
}
