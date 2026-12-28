import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/reports/domain/services/report_analytics_service.dart';
import 'package:poka_ce/features/reports/presentation/controllers/report_notifier.dart';
import 'package:poka_ce/features/reports/presentation/widgets/report_cashflow_chart.dart';
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

import '../../../../../support/fake_settings_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Widget wrap(ReportData data, {bool isBalanceVisible = true, CurrencyModel currency = idr}) {
    return ProviderScope(
      overrides: [
        reportProvider.overrideWithValue(ReportState(isLoading: false, data: data)),
        settingsProvider.overrideWith(() => FakeSettingsNotifier(currency)),
        balanceVisibilityProvider.overrideWithValue(isBalanceVisible),
      ],
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: const Scaffold(
            body: SingleChildScrollView(padding: EdgeInsets.all(16), child: ReportCashflowChart()),
          ),
        ),
      ),
    );
  }

  group('ReportCashflowChart', () {
    testWidgets('shows no data and zero average when trend is empty', (tester) async {
      await tester.pumpWidget(wrap(const ReportData()));
      await tester.pumpAndSettle();

      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('No data for this period'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('renders bar chart with labels and computed average', (tester) async {
      final data = ReportData(
        summary: const ReportSummary(totalExpense: 1200),
        trendPoints: const [
          ReportTrendPoint(label: 'W1', income: 500, expense: 400),
          ReportTrendPoint(label: 'W2', income: 700, expense: 800),
        ],
      );
      await tester.pumpWidget(wrap(data));
      await tester.pumpAndSettle();

      expect(find.text('W1'), findsOneWidget);
      expect(find.text('W2'), findsOneWidget);
      // average = 1200 / 2 = 600
      expect(find.text('600'), findsOneWidget);
    });

    testWidgets('obscures average when balance visibility is false', (tester) async {
      final data = ReportData(
        summary: const ReportSummary(totalExpense: 1200),
        trendPoints: const [
          ReportTrendPoint(label: 'W1', income: 500, expense: 400),
          ReportTrendPoint(label: 'W2', income: 700, expense: 800),
        ],
      );
      await tester.pumpWidget(wrap(data, isBalanceVisible: false));
      await tester.pumpAndSettle();

      expect(find.text('••••••'), findsWidgets);
      expect(find.text('600'), findsNothing);
    });

    testWidgets('converts cents to dollars in the average and the axis', (tester) async {
      final data = ReportData(
        summary: const ReportSummary(totalExpense: 120000),
        trendPoints: const [
          ReportTrendPoint(label: 'W1', income: 50000, expense: 40000),
          ReportTrendPoint(label: 'W2', income: 70000, expense: 80000),
        ],
      );
      await tester.pumpWidget(wrap(data, currency: usd));
      await tester.pumpAndSettle();

      // average = 120000 / 2 cents = 600 dollars
      expect(find.text('600'), findsWidgets);
      expect(find.textContaining('K'), findsNothing);
    });
  });
}
