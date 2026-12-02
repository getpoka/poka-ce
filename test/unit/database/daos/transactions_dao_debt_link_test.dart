import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late AppDatabase db;
  setUp(() => db = AppDatabase(connection: NativeDatabase.memory()));
  tearDown(() async => db.close());

  group('TransactionsDao debt link - disbursement is not a repayment', () {
    Future<void> seedDebtWithRepayment() async {
      await db
          .into(db.accounts)
          .insert(
            AccountsCompanion.insert(
              id: const Value('acc1'),
              name: 'Wallet',
              type: AccountType.assets,
              balance: const Value(0),
            ),
          );

      // Borrowed 2,500,000 with 200,000 interest -> 2,700,000 total owed.
      await db.debtsDao.insertDebtWithTransaction(
        DebtsCompanion.insert(
          id: const Value('d1'),
          personName: 'Alice',
          type: DebtType.debt,
          amount: 2700000,
          disbursedAmount: const Value(2500000),
          remainingAmount: 2700000,
          status: DebtStatus.active,
        ),
        TransactionsCompanion.insert(
          id: const Value('disbursement'),
          accountId: 'acc1',
          type: TransactionType.income,
          amount: 2500000,
          transactionDate: '2026-01-01T10:00:00',
          debtId: const Value('d1'),
        ),
        TransactionItemsCompanion.insert(
          id: const Value('disbursement-item'),
          transactionId: 'disbursement',
          amount: 2500000,
        ),
      );

      // Pay back 200,000.
      await db.transactionsDao.insertTransactionWithItems(
        TransactionsCompanion.insert(
          id: const Value('repayment-1'),
          accountId: 'acc1',
          type: TransactionType.expense,
          amount: 200000,
          transactionDate: '2026-01-05T10:00:00',
          debtId: const Value('d1'),
        ),
        [
          TransactionItemsCompanion.insert(
            id: const Value('repayment-1-item'),
            transactionId: 'repayment-1',
            amount: 200000,
          ),
        ],
      );
    }

    test('editing the disbursement date keeps the paid progress', () async {
      await seedDebtWithRepayment();

      var debt = await db.debtsDao.getDebt('d1');
      expect(debt!.remainingAmount, 2500000);
      expect(debt.status, DebtStatus.active);

      // Edit the loan date from the transaction page: reverse old, insert new.
      await db.transactionsDao.updateTransaction(
        TransactionsCompanion.insert(
          id: const Value('disbursement'),
          accountId: 'acc1',
          type: TransactionType.income,
          amount: 2500000,
          transactionDate: '2026-01-02T10:00:00',
          debtId: const Value('d1'),
        ),
        [
          TransactionItemsCompanion.insert(
            id: const Value('disbursement-item'),
            transactionId: 'disbursement',
            amount: 2500000,
          ),
        ],
      );

      debt = await db.debtsDao.getDebt('d1');
      expect(debt!.remainingAmount, 2500000);
      expect(debt.status, DebtStatus.active);

      // Wallet still reflects only the 200,000 repayment.
      final account = await (db.select(db.accounts)..where((a) => a.id.equals('acc1'))).getSingle();
      expect(account.balance, 2300000);
    });

    test('deleting the disbursement does not change the paid progress', () async {
      await seedDebtWithRepayment();

      await db.transactionsDao.deleteTransaction('disbursement');

      final debt = await db.debtsDao.getDebt('d1');
      expect(debt!.remainingAmount, 2500000);
      expect(debt.status, DebtStatus.active);
    });
  });
}
