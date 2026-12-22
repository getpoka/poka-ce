import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/database/database.dart' hide Transaction;
import 'package:poka_ce/features/recurring/data/recurring_repository_impl.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_processor_service.dart';
import 'package:poka_ce/features/transactions/data/transaction_repository_impl.dart';

/// Runs the processor against a real database to check the resulting ledger.
class _FailingUpdates extends RecurringRepositoryImpl {
  new(super.dao);

  @override
  Future<Result<void, Failure>> updateRecurring(RecurringTransactionModel model) async =>
      const ErrorResult(DatabaseFailure('disk full'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  late RecurringRepositoryImpl recurringRepo;
  late TransactionRepositoryImpl transactionRepo;

  setUp(() async {
    db = AppDatabase(connection: NativeDatabase.memory());
    recurringRepo = RecurringRepositoryImpl(db.recurringDao);
    transactionRepo = TransactionRepositoryImpl(db.transactionsDao);
    for (final id in ['wallet', 'savings']) {
      await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(
              id: Value(id),
              name: id,
              type: AccountType.assets,
              balance: const Value(1000000),
              initialBalance: const Value(1000000),
            ),
          );
    }
  });
  tearDown(() => db.close());

  Future<void> schedule(
    RecurringPeriod period,
    String nextDate, {
    TransactionType type = TransactionType.expense,
    String? destination,
  }) => recurringRepo.createRecurring(
    RecurringTransactionModel(
      id: 'r1',
      accountId: 'wallet',
      destinationAccountId: destination,
      type: type,
      amount: 1250,
      period: period,
      nextDate: nextDate,
      createdAt: DateTime.utc(2025),
      updatedAt: DateTime.utc(2025),
    ),
  );

  Future<int> run(DateTime asOf, {RecurringRepositoryImpl? repo}) async {
    final result = await RecurringProcessorService(
      recurringRepository: repo ?? recurringRepo,
      transactionRepository: transactionRepo,
    ).run(asOf);
    return (result as Success<int, Failure>).value;
  }

  Future<List<String>> dates() async =>
      (await db.select(db.transactions).get()).map((t) => t.transactionDate.substring(0, 10)).toList()..sort();
  Future<int> balance(String id) async => (await db.accountsDao.getAccount(id))!.balance;
  Future<String> nextDate() async => (await db.select(db.recurringTransactions).getSingle()).nextDate;

  test('posts every missed month on the right day and moves the balance once per month', () async {
    await schedule(RecurringPeriod.monthly, '2026-01-31');

    expect(await run(DateTime(2026, 5, 1)), 4);

    expect(await dates(), ['2026-01-31', '2026-02-28', '2026-03-31', '2026-04-30']);
    expect(await nextDate(), '2026-05-31');
    expect(await balance('wallet'), 1000000 - 4 * 1250);
    expect(await run(DateTime(2026, 5, 1)), 0);
  });

  test('opening the app once a month still returns to the 31st', () async {
    await schedule(RecurringPeriod.monthly, '2026-01-31');
    for (final day in [DateTime(2026, 1, 31), DateTime(2026, 2, 28), DateTime(2026, 3, 31), DateTime(2026, 4, 30)]) {
      expect(await run(day), 1);
    }
    expect(await nextDate(), '2026-05-31');
  });

  test('does not repeat a transaction when moving the schedule failed', () async {
    await schedule(RecurringPeriod.monthly, '2026-01-10');

    expect(await run(DateTime(2026, 1, 10), repo: _FailingUpdates(db.recurringDao)), 1);
    expect(await nextDate(), '2026-01-10');
    expect(await run(DateTime(2026, 1, 10)), 0);

    expect(await dates(), ['2026-01-10']);
    expect(await nextDate(), '2026-02-10');
    expect(await balance('wallet'), 1000000 - 1250);
  });

  test('two copies of a schedule create the same transaction and item ids', () async {
    await schedule(RecurringPeriod.daily, '2026-01-10');
    await run(DateTime(2026, 1, 11));
    final first = {for (final t in await db.select(db.transactions).get()) t.id};
    final firstItems = {for (final i in await db.select(db.transactionItems).get()) i.id};
    expect(first, hasLength(2));
    expect(first.every((id) => id[14] == '7'), isTrue);

    await db.delete(db.transactions).go();
    await db.delete(db.recurringTransactions).go();
    await schedule(RecurringPeriod.daily, '2026-01-10');
    await run(DateTime(2026, 1, 11));

    expect({for (final t in await db.select(db.transactions).get()) t.id}, first);
    expect({for (final i in await db.select(db.transactionItems).get()) i.id}, firstItems);
  });

  test('a transfer that lost its destination does not take money out', () async {
    await schedule(RecurringPeriod.monthly, '2026-01-10', type: TransactionType.transfer);
    expect(await run(DateTime(2026, 3, 10)), 0);
    expect(await balance('wallet'), 1000000);
  });

  test('scheduled transfers move the same amount between both accounts', () async {
    await schedule(RecurringPeriod.weekly, '2026-01-05', type: TransactionType.transfer, destination: 'savings');
    expect(await run(DateTime(2026, 1, 19)), 3);
    expect(await balance('wallet'), 1000000 - 3 * 1250);
    expect(await balance('savings'), 1000000 + 3 * 1250);
  });

  group('settling the next occurrence early', () {
    RecurringProcessorService service({RecurringRepositoryImpl? repo}) =>
        RecurringProcessorService(recurringRepository: repo ?? recurringRepo, transactionRepository: transactionRepo);
    Future<RecurringTransactionModel> current() async =>
        (await recurringRepo.getRecurringById('r1') as Success<RecurringTransactionModel, Failure>).value;
    Future<bool> ok(Future<Result<bool, Failure>> result) async => (await result as Success<bool, Failure>).value;

    test('records on the due date and the automatic run does not repeat it', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');

      expect(await ok(service().recordNext(await current())), isTrue);

      expect(await dates(), ['2026-03-10']);
      expect(await nextDate(), '2026-04-10');
      expect(await balance('wallet'), 1000000 - 1250);
      expect(await run(DateTime(2026, 3, 10)), 0);
      expect(await balance('wallet'), 1000000 - 1250);
    });

    test('another amount applies to this occurrence only', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');

      expect(await ok(service().recordNext(await current(), amount: 1999)), isTrue);
      expect(await balance('wallet'), 1000000 - 1999);
      final item = await db.select(db.transactionItems).getSingle();
      expect(item.amount, 1999);

      expect(await run(DateTime(2026, 4, 10)), 1);
      expect(await balance('wallet'), 1000000 - 1999 - 1250);
    });

    test('gets the same id as the automatic run on a copy of the ledger', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      await service().recordNext(await current(), amount: 1999);
      final early = (await db.select(db.transactions).getSingle()).id;

      await db.delete(db.transactionItems).go();
      await db.delete(db.transactions).go();
      await db.delete(db.recurringTransactions).go();
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      await run(DateTime(2026, 3, 10));
      expect((await db.select(db.transactions).getSingle()).id, early);
    });

    test('a second tap on the same occurrence changes nothing', () async {
      await schedule(RecurringPeriod.weekly, '2026-03-10');
      final shown = await current();

      expect(await ok(service().recordNext(shown)), isTrue);
      expect(await ok(service().recordNext(shown)), isFalse);
      expect(await ok(service().skipNext(shown)), isFalse);

      expect(await dates(), ['2026-03-10']);
      expect(await nextDate(), '2026-03-17');
    });

    test('moves money between both accounts of a transfer', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10', type: TransactionType.transfer, destination: 'savings');
      expect(await ok(service().recordNext(await current())), isTrue);
      expect(await balance('wallet'), 1000000 - 1250);
      expect(await balance('savings'), 1000000 + 1250);
    });

    test('a transfer without destination can be skipped but not recorded', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10', type: TransactionType.transfer);
      expect(await service().recordNext(await current()), isA<ErrorResult<bool, Failure>>());
      expect(await dates(), isEmpty);
      expect(await nextDate(), '2026-03-10');
      expect(await ok(service().skipNext(await current())), isTrue);
      expect(await nextDate(), '2026-04-10');
    });

    test('rejects an amount of zero or less', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      for (final amount in [0, -5]) {
        expect(await service().recordNext(await current(), amount: amount), isA<ErrorResult<bool, Failure>>());
      }
      expect(await balance('wallet'), 1000000);
      expect(await nextDate(), '2026-03-10');
    });

    test('retrying after the schedule could not move keeps one transaction', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      final failing = service(repo: _FailingUpdates(db.recurringDao));
      expect(await failing.recordNext(await current(), amount: 1999), isA<ErrorResult<bool, Failure>>());
      expect(await ok(service().recordNext(await current(), amount: 1999)), isTrue);
      expect(await dates(), ['2026-03-10']);
      expect(await balance('wallet'), 1000000 - 1999);
    });

    test('skip leaves the ledger alone and can be undone', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      final before = await current();

      expect(await ok(service().skipNext(before)), isTrue);
      expect(await nextDate(), '2026-04-10');
      expect(await run(DateTime(2026, 3, 31)), 0);
      expect(await balance('wallet'), 1000000);

      expect(await ok(service().undoSkip(before, skippedTo: '2026-04-10')), isTrue);
      expect(await nextDate(), '2026-03-10');
      expect(await run(DateTime(2026, 3, 10)), 1);
    });

    test('undo does nothing once the schedule has moved on', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      final before = await current();
      await service().skipNext(before);
      await service().recordNext(await current());

      expect(await ok(service().undoSkip(before, skippedTo: '2026-04-10')), isFalse);
      expect(await nextDate(), '2026-05-10');
    });

    test('a schedule on the 31st returns to it after skipped months', () async {
      await schedule(RecurringPeriod.monthly, '2025-12-31');
      expect(await run(DateTime(2025, 12, 31)), 1);

      await service().skipNext(await current());
      expect(await nextDate(), '2026-02-28');
      await service().skipNext(await current());
      expect(await nextDate(), '2026-03-31');
      await service().skipNext(await current());
      expect(await nextDate(), '2026-04-30');
      await service().recordNext(await current());
      expect(await nextDate(), '2026-05-31');
    });

    test('skipping February 28th of a monthly 28th schedule stays on the 28th', () async {
      await schedule(RecurringPeriod.monthly, '2026-01-28');
      await run(DateTime(2026, 1, 28));
      await service().skipNext(await current());
      expect(await nextDate(), '2026-03-28');
    });

    test('a paused schedule is left alone', () async {
      await schedule(RecurringPeriod.monthly, '2026-03-10');
      await recurringRepo.updateRecurring((await current()).copyWith(isActive: false));
      expect(await ok(service().recordNext(await current())), isFalse);
      expect(await dates(), isEmpty);
    });
  });
}
