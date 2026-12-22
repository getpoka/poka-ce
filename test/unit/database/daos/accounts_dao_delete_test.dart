import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  setUp(() => db = AppDatabase(connection: NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> account(String id, {String? parent, int initial = 0}) => db
      .into(db.accounts)
      .insert(
        AccountsCompanion.insert(
          id: Value(id),
          name: id,
          type: AccountType.assets,
          parentId: Value(parent),
          balance: Value(initial),
          initialBalance: Value(initial),
        ),
      );

  Future<void> post(String id, TransactionType type, String from, int amount, {String? to}) =>
      db.transactionsDao.insertTransactionWithItems(
        TransactionsCompanion.insert(
          id: Value(id),
          accountId: from,
          destinationAccountId: Value(to),
          type: type,
          amount: amount,
          transactionDate: '2026-01-01T10:00:00',
        ),
        [TransactionItemsCompanion.insert(transactionId: id, amount: amount)],
      );

  /// Recomputes a balance from the initial balance and the remaining ledger.
  Future<int> ledger(String id) async {
    final acc = (await db.accountsDao.getAccount(id))!;
    var sum = acc.initialBalance;
    for (final t in await db.select(db.transactions).get()) {
      if (t.accountId == id) sum += t.type == TransactionType.income ? t.amount : -t.amount;
      if (t.destinationAccountId == id) sum += t.amount;
    }
    return sum;
  }

  test('deleting an account keeps other balances and their ledger in agreement', () async {
    await account('bank', initial: 100000);
    await account('cash');
    await account('pocket', parent: 'cash');
    await post('t1', TransactionType.transfer, 'bank', 30000, to: 'cash');
    await post('t2', TransactionType.transfer, 'bank', 5000, to: 'pocket');
    await post('t3', TransactionType.transfer, 'cash', 1250, to: 'bank');
    await post('t4', TransactionType.transfer, 'cash', 700, to: 'pocket');
    await post('t5', TransactionType.expense, 'bank', 999);
    await post('t6', TransactionType.expense, 'cash', 50);

    final before = (await db.accountsDao.getAccount('bank'))!.balance;
    expect(before, 100000 - 30000 - 5000 + 1250 - 999);

    expect(await db.accountsDao.deleteAccount('cash'), 1);

    expect((await db.accountsDao.getAccount('bank'))!.balance, before);
    expect(await ledger('bank'), before);
    expect(await db.accountsDao.getAccount('pocket'), isNull);
    expect((await db.select(db.transactions).get()).map((t) => t.id), ['t5']);
  });

  test('deleting a goal pocket keeps the funding account correct', () async {
    await account('bank', initial: 100000);
    await db.goalsDao.insertGoalWithAccount(
      GoalsCompanion.insert(
        id: const Value('g1'),
        accountId: 'goal',
        name: 'Trip',
        targetAmount: 5000,
        status: const Value(GoalStatus.active),
      ),
      AccountsCompanion.insert(id: const Value('goal'), name: 'Trip', type: AccountType.goal),
    );
    await post('t1', TransactionType.transfer, 'bank', 5000, to: 'goal');
    await post('t2', TransactionType.expense, 'goal', 5000);

    await db.goalsDao.deleteGoalWithAccount('g1');

    expect((await db.accountsDao.getAccount('bank'))!.balance, 95000);
    expect(await ledger('bank'), 95000);
  });

  test('scheduled transfers into a deleted account are paused', () async {
    await account('bank');
    await account('cash');
    await db
        .into(db.recurringTransactions)
        .insert(
          RecurringTransactionsCompanion.insert(
            id: const Value('r1'),
            accountId: 'bank',
            destinationAccountId: const Value('cash'),
            type: TransactionType.transfer,
            amount: 100,
            period: RecurringPeriod.monthly,
            nextDate: '2026-01-01',
          ),
        );

    await db.accountsDao.deleteAccount('cash');

    final row = await db.select(db.recurringTransactions).getSingle();
    expect(row.isActive, isFalse);
    expect(row.destinationAccountId, isNull);
  });
}
