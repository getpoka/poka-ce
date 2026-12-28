import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/reports/domain/services/report_analytics_service.dart';
import 'package:poka_ce/features/reports/presentation/widgets/category_item_tile.dart';
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

import '../../../../../support/fake_settings_notifier.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Widget wrap(
    ReportCategoryItem item, {
    bool? isVisible,
    bool isBalanceVisible = true,
    VoidCallback? onTap,
    CurrencyModel currency = idr,
  }) {
    return ProviderScope(
      overrides: [
        settingsProvider.overrideWith(() => FakeSettingsNotifier(currency)),
        balanceVisibilityProvider.overrideWithValue(isBalanceVisible),
      ],
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: CategoryItemTile(item: item, rank: 1, isVisible: isVisible, onTap: onTap),
            ),
          ),
        ),
      ),
    );
  }

  group('CategoryItemTile', () {
    testWidgets('renders rank, name, amount and ratio', (tester) async {
      final item = ReportCategoryItem(name: 'Food', color: '#FF0000', amount: 1500, ratio: 0.5, txCount: 3);
      await tester.pumpWidget(wrap(item));

      expect(find.text('1'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('1.5K'), findsOneWidget);
      expect(find.text('50.0%'), findsOneWidget);
    });

    testWidgets('obscures amount when balance visibility is false', (tester) async {
      final item = ReportCategoryItem(name: 'Food', color: '#FF0000', amount: 1500, ratio: 0.5, txCount: 3);
      await tester.pumpWidget(wrap(item, isBalanceVisible: false));

      expect(find.text('••••••'), findsOneWidget);
      expect(find.text('1.5K'), findsNothing);
    });

    testWidgets('respects explicit isVisible override parameter', (tester) async {
      final item = ReportCategoryItem(name: 'Food', color: '#FF0000', amount: 1500, ratio: 0.5, txCount: 3);
      await tester.pumpWidget(wrap(item, isVisible: false));

      expect(find.text('••••••'), findsOneWidget);
      expect(find.text('1.5K'), findsNothing);
    });

    testWidgets('falls back to theme color for invalid hex', (tester) async {
      final item = ReportCategoryItem(name: 'Broken', color: 'oops', amount: 100, ratio: 1.0, txCount: 1);
      await tester.pumpWidget(wrap(item));

      expect(find.text('Broken'), findsOneWidget);
      expect(find.text('100.0%'), findsOneWidget);
    });

    testWidgets('invokes onTap when the row is tapped', (tester) async {
      var taps = 0;
      final item = ReportCategoryItem(
        categoryId: 'c1',
        name: 'Food',
        color: '#FF0000',
        amount: 1500,
        ratio: 0.5,
        txCount: 3,
      );
      await tester.pumpWidget(wrap(item, onTap: () => taps++));

      await tester.tap(find.text('Food'));
      await tester.pump();

      expect(taps, 1);
    });

    testWidgets('converts cents to dollars for a currency with decimals', (tester) async {
      final item = ReportCategoryItem(name: 'Food', color: '#FF0000', amount: 150000, ratio: 0.5, txCount: 3);
      await tester.pumpWidget(wrap(item, currency: usd));

      expect(find.text('1.5K'), findsOneWidget);
    });
  });
}
