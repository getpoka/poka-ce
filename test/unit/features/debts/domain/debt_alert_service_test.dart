import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/converters/local_date_converter.dart';
import 'package:poka_ce/database/database.dart';
import 'package:poka_ce/features/debts/domain/debt_alert_service_provider.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  late AppDatabase db;
  late ProviderContainer container;
  late List<String> shown;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    shown = [];
    binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'show') shown.add((call.arguments as Map)['body'] as String);
      return null;
    });
    db = AppDatabase(connection: NativeDatabase.memory());
    container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
  });
  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    container.dispose();
    await db.close();
  });

  Future<void> debt(String id, int remaining, DebtStatus status, int dueInDays) async {
    final now = DateTime.now();
    await db.debtsDao.insertDebt(
      DebtsCompanion.insert(
        id: Value(id),
        personName: id,
        type: DebtType.debt,
        amount: 2500,
        remainingAmount: remaining,
        status: status,
        dueDate: Value(todayAsLocalDate(DateTime(now.year, now.month, now.day + dueInDays))),
      ),
    );
  }

  Future<void> useCurrency(String code) async {
    final currency = await (db.select(db.currencies)..where((c) => c.code.equals(code))).getSingle();
    await db.settingsDao.setSetting('baseCurrencyId', currency.id);
  }

  test('reminds about unpaid debts only', () async {
    await useCurrency('IDR');
    await debt('paid', 0, DebtStatus.paid, -5);
    await debt('later', 2500, DebtStatus.active, 4);
    await container.read(debtAlertServiceProvider).checkAlerts();
    expect(shown, isEmpty);

    await debt('soon', 2500, DebtStatus.active, 3);
    await debt('overdue', 2500, DebtStatus.active, -1);
    await container.read(debtAlertServiceProvider).checkAlerts();
    expect(shown, hasLength(2));
  });

  test('shows amounts with the decimals of the currency', () async {
    await useCurrency('USD');
    await debt('overdue', 1250, DebtStatus.active, -1);
    await container.read(debtAlertServiceProvider).checkAlerts();
    expect(shown.single, matches(RegExp(r'12[.,]50')));
    expect(shown.single, isNot(contains('1250')));
  });
}
