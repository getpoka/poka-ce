import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:drift/native.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/core/extensions/string_extension.dart';
import 'package:poka_ce/core/services/preferences_service.dart';
import 'package:poka_ce/database/database.dart' hide Transaction;
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/domain/settings_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/features/transactions/presentation/widgets/forms/transaction_form_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/goals/domain/goal_model.dart';
import 'package:poka_ce/features/goals/presentation/controllers/goal_detail_notifier.dart';
import 'package:poka_ce/features/goals/presentation/controllers/goal_notifier.dart';
import 'package:poka_ce/features/transactions/domain/i_transaction_repository.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

class _FakeGoalNotifier extends GoalNotifier {
  bool deleteCalled = false;
  bool updateCalled = false;
  GoalModel? updatedGoal;

  @override
  Stream<List<GoalModel>> build() => const Stream.empty();

  @override
  Future<void> deleteGoal(String id) async {
    deleteCalled = true;
  }

  @override
  Future<void> updateGoal(GoalModel model) async {
    updateCalled = true;
    updatedGoal = model;
  }
}

class _UsdSettings extends SettingsNotifier {
  @override
  SettingsState build() => SettingsState(
    settings: SettingsModel(
      themeMode: 'light',
      baseCurrency: CurrencyModel(id: 'usd', code: 'USD', name: 'US Dollar', symbol: r'$', precision: 2),
    ),
  );
}

void main() {
  Widget wrap(Widget child, ProviderContainer container) {
    return UncontrolledProviderScope(
      container: container,
      child: TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: Scaffold(body: child),
        ),
      ),
    );
  }

  group('GoalDetailNotifier', () {
    late ProviderContainer container;
    late _FakeGoalNotifier fakeGoalNotifier;

    final dummyGoal = GoalModel(
      id: 'g1',
      accountId: 'a1',
      name: 'Test',
      targetAmount: 100,
      status: GoalStatus.active,
      createdAt: DateTime(2020),
      updatedAt: DateTime(2020),
    );

    setUp(() {
      fakeGoalNotifier = _FakeGoalNotifier();
      container = ProviderContainer(overrides: [goalProvider.overrideWith(() => fakeGoalNotifier)]);
    });

    tearDown(() {
      container.dispose();
    });

    testWidgets('fulfillGoal fills in the target in major units', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final db = AppDatabase(connection: NativeDatabase.memory());
      final scope = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          databaseProvider.overrideWithValue(db),
          goalProvider.overrideWith(() => fakeGoalNotifier),
          settingsProvider.overrideWith(_UsdSettings.new),
        ],
      );
      await tester.pumpWidget(
        wrap(
          Consumer(
            builder: (context, ref, _) => TextButton(
              onPressed: () =>
                  ref.read(goalDetailProvider.notifier).fulfillGoal(context, dummyGoal.copyWith(targetAmount: 125050)),
              child: const Text('fulfill'),
            ),
          ),
          scope,
        ),
      );
      await tester.tap(find.text('fulfill'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      final form = tester.widget<TransactionFormSheet>(find.byType(TransactionFormSheet));
      expect(form.initialAmount!.toMinorUnits(precision: 2), 125050);

      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      scope.dispose();
      await tester.pumpAndSettle();
      await db.close();
    });

    testWidgets('deleteGoal confirmation true', (tester) async {
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  container.read(goalDetailProvider.notifier).deleteGoal(context, dummyGoal, currentBalance: 0);
                },
                child: const Text('Delete'),
              );
            },
          ),
          container,
        ),
      );

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      // Tap delete on confirm dialog
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();

      expect(fakeGoalNotifier.deleteCalled, isTrue);
    });

    testWidgets('deleteGoal confirmation false', (tester) async {
      await tester.pumpWidget(
        wrap(
          Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  container.read(goalDetailProvider.notifier).deleteGoal(context, dummyGoal, currentBalance: 0);
                },
                child: const Text('Delete'),
              );
            },
          ),
          container,
        ),
      );

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      // Tap cancel on confirm dialog
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(fakeGoalNotifier.deleteCalled, isFalse);
    });

    test('goalTransactions provider success', () async {
      final fakeTxRepo = _FakeTransactionRepo();
      final c = ProviderContainer(overrides: [transactionRepositoryProvider.overrideWith((ref) => fakeTxRepo)]);
      addTearDown(c.dispose);

      final sub = c.listen(goalTransactionsProvider(dummyGoal), (_, __) {});

      final res = await c.read(goalTransactionsProvider(dummyGoal).future);
      expect(res, isEmpty);
    });
  });
}

class _FakeTransactionRepo implements ITransactionRepository {
  @override
  Stream<Result<List<TransactionModel>, Failure>> watchTransactions({
    String? startDate,
    String? endDate,
    String? accountId,
    String? categoryId,
    String? goalId,
    Set<String>? categoryIds,
    Set<String>? accountIds,
    Set<TransactionType>? types,
    Set<String>? debtIds,
    Set<String>? recurringIds,
    int? limit,
  }) {
    return Stream.value(const Success(<TransactionModel>[]));
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
