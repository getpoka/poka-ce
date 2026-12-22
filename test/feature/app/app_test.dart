import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/app.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/services/preferences_service.dart';
import 'package:poka_ce/database/database.dart';
import 'package:poka_ce/features/settings/presentation/controllers/app_lock_controller.dart';
import 'package:drift/native.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late DateTime clock;

  /// Starts the app unlocked with the lock enabled.
  Future<(ProviderContainer, AppDatabase)> start(WidgetTester tester) async {
    clock = DateTime(2026, 1, 1, 9);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'app_lock_enabled': true});
    final db = AppDatabase(connection: NativeDatabase.memory());
    await db.customSelect('SELECT 1').get();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(await SharedPreferences.getInstance()),
        databaseProvider.overrideWithValue(db),
      ],
    );
    container.listen(appLockControllerProvider, (_, _) {});
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: PokaApp(now: () => clock),
      ),
    );
    await tester.pumpAndSettle();
    container.read(appLockControllerProvider.notifier).unlock();
    await tester.pumpAndSettle();
    return (container, db);
  }

  /// Sends the app away and back the way Android does, drawing frames only when allowed.
  Future<void> background(WidgetTester tester, Duration away) async {
    Future<void> go(AppLifecycleState state) async {
      tester.binding.handleAppLifecycleStateChanged(state);
      if (tester.binding.framesEnabled) await tester.pump();
    }

    await go(AppLifecycleState.inactive);
    await go(AppLifecycleState.hidden);
    await go(AppLifecycleState.paused);
    clock = clock.add(away);
    await go(AppLifecycleState.hidden);
    await go(AppLifecycleState.inactive);
    await go(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  }

  Future<void> stop(WidgetTester tester, ProviderContainer container, AppDatabase db) async {
    // Drift cannot close while the app still listens to it.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
    container.dispose();
    await tester.pumpAndSettle();
    await db.close();
  }

  testWidgets('locks after a minute in the background unless a system dialog is open', (tester) async {
    final (container, db) = await start(tester);
    bool unlocked() => container.read(appLockControllerProvider).isAuthenticated;
    expect(unlocked(), isTrue);

    container.listen(appLockSuppressionProvider, (_, _) {});
    container.read(appLockSuppressionProvider.notifier).suppress();
    await background(tester, const Duration(minutes: 5));
    expect(unlocked(), isTrue);
    container.read(appLockSuppressionProvider.notifier).release();

    await background(tester, const Duration(seconds: 59));
    expect(unlocked(), isTrue);

    await background(tester, const Duration(minutes: 1));
    expect(unlocked(), isFalse);
    await stop(tester, container, db);
  });
}
