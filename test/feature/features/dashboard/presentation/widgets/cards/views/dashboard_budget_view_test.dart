import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/dashboard/presentation/widgets/cards/views/dashboard_budget_view.dart';
import 'package:poka_ce/shared/widgets/poka_donut_chart.dart';
import 'package:poka_ce/theme/theme.dart';
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/dashboard_notifier.dart';
import 'package:poka_ce/core/enums.dart';

import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';

import '../../../../../../../support/fake_settings_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  Widget createWidget(DashboardState state, {bool isVisible = true, CurrencyModel currency = idr}) {
    return ProviderScope(
      overrides: [
        settingsProvider.overrideWith(() => FakeSettingsNotifier(currency)),
        dashboardProvider.overrideWith(() => _FakeDashboardNotifier(state)),
        balanceVisibilityProvider.overrideWith(() => _FakeBalanceVisibilityNotifier(isVisible)),
      ],
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: const Scaffold(body: SingleChildScrollView(child: DashboardBudgetView())),
        ),
      ),
    );
  }

  group('DashboardBudgetView', () {
    testWidgets('renders with empty allocations shows empty donut', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(createWidget(const DashboardState()));
      await tester.pump();

      expect(find.byType(PokaDonutChart), findsOneWidget);
      expect(find.text('Needs (50%)'), findsOneWidget);
      expect(find.text('Wants (30%)'), findsOneWidget);
      expect(find.text('Savings (20%)'), findsOneWidget);
      // All values should be 0 formatted
      expect(find.text('0'), findsNWidgets(3));
    });

    testWidgets('renders with need/want/saving allocations', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        createWidget(
          DashboardState(
            budgetAllocations: {
              TransactionAllocation.need: 5000000,
              TransactionAllocation.want: 3000000,
              TransactionAllocation.saving: 2000000,
            },
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(PokaDonutChart), findsOneWidget);
      expect(find.text('Needs (50%)'), findsOneWidget);
      expect(find.text('Wants (30%)'), findsOneWidget);
      expect(find.text('Savings (20%)'), findsOneWidget);
      // Check compact formats: 5M -> 5.0M etc.
      expect(find.textContaining('5.0M'), findsOneWidget);
      expect(find.textContaining('3.0M'), findsOneWidget);
      expect(find.textContaining('2.0M'), findsOneWidget);
      // Progress indicators
      expect(find.byType(LinearProgressIndicator), findsNWidgets(3));
    });

    testWidgets('renders with only need allocation', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(createWidget(DashboardState(budgetAllocations: {TransactionAllocation.need: 10000000})));
      await tester.pump();

      expect(find.byType(PokaDonutChart), findsOneWidget);
      expect(find.text('Needs (50%)'), findsOneWidget);
      // want and saving should be 0
      expect(find.text('0'), findsNWidgets(2));
    });

    testWidgets('renders with zero want and saving but non-zero need', (tester) async {
      await tester.pumpWidget(
        createWidget(
          DashboardState(
            budgetAllocations: {
              TransactionAllocation.need: 169000000,
              TransactionAllocation.want: 0,
              TransactionAllocation.saving: 0,
            },
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(PokaDonutChart), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsNWidgets(3));
    });

    testWidgets('handles large mix and ensures proportions computed', (tester) async {
      await tester.pumpWidget(
        createWidget(
          DashboardState(
            budgetAllocations: {
              TransactionAllocation.need: 100,
              TransactionAllocation.want: 200,
              TransactionAllocation.saving: 300,
            },
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(PokaDonutChart), findsOneWidget);
    });

    testWidgets('obscures budget allocation amounts when balanceVisibility is false', (tester) async {
      await tester.pumpWidget(
        createWidget(
          DashboardState(
            budgetAllocations: {
              TransactionAllocation.need: 500,
              TransactionAllocation.want: 300,
              TransactionAllocation.saving: 200,
            },
          ),
          isVisible: false,
        ),
      );
      await tester.pump();

      expect(find.text('••••••'), findsNWidgets(3));
      expect(find.text('500'), findsNothing);
      expect(find.text('300'), findsNothing);
      expect(find.text('200'), findsNothing);
    });

    testWidgets('converts cents to dollars for a currency with decimals', (tester) async {
      await tester.pumpWidget(
        createWidget(
          DashboardState(
            budgetAllocations: {
              TransactionAllocation.need: 50000,
              TransactionAllocation.want: 30000,
              TransactionAllocation.saving: 20000,
            },
          ),
          currency: usd,
        ),
      );
      await tester.pump();

      expect(find.text('500'), findsOneWidget);
      expect(find.text('300'), findsOneWidget);
      expect(find.text('200'), findsOneWidget);
    });
  });
}

class _FakeDashboardNotifier extends DashboardNotifier {
  final DashboardState _state;
  _FakeDashboardNotifier(this._state);
  @override
  DashboardState build() => _state;
}

class _FakeBalanceVisibilityNotifier extends BalanceVisibility {
  final bool _initial;
  _FakeBalanceVisibilityNotifier(this._initial);
  @override
  bool build() => _initial;
}
