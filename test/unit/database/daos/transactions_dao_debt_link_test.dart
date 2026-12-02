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

  const principal = 2500000;
  const total = 2700000;
  const installment = 200000;

  /// Seeds one debt or loan with its disbursement transaction.
  ///
  /// A debt adds borrowed cash (income); a loan removes lent cash (expense).
  Future<void> seedDebt(DebtType type) async {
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
    final isDebt = type == DebtType.debt;
    await db.debtsDao.insertDebtWithTransaction(
      DebtsCompanion.insert(
        id: const Value('d1'),
        personName: 'Alice',
        type: type,
        amount: total,
        disbursedAmount: const Value(principal),
        remainingAmount: total,
        status: DebtStatus.active,
      ),
      TransactionsCompanion.insert(
        id: const Value('disbursement'),
        accountId: 'acc1',
        type: isDebt ? TransactionType.income : TransactionType.expense,
        amount: principal,
        transactionDate: '2026-01-01T10:00:00',
        debtId: const Value('d1'),
      ),
      TransactionItemsCompanion.insert(
        id: const Value('disbursement-item'),
        transactionId: 'disbursement',
        amount: principal,
      ),
    );
  }

  /// Records a repayment in the direction that pays the obligation back.
  Future<void> addRepayment(DebtType type, {String id = 'repayment-1', int amount = installment}) async {
    final isDebt = type == DebtType.debt;
    await db.transactionsDao.insertTransactionWithItems(
      TransactionsCompanion.insert(
        id: Value(id),
        accountId: 'acc1',
        type: isDebt ? TransactionType.expense : TransactionType.income,
        amount: amount,
        transactionDate: '2026-01-05T10:00:00',
        debtId: const Value('d1'),
      ),
      [TransactionItemsCompanion.insert(id: Value('$id-item'), transactionId: id, amount: amount)],
    );
  }

  /// Reverses and re-inserts the disbursement, the way the transaction form does.
  Future<void> editDisbursement(DebtType type, {String date = '2026-01-02T10:00:00'}) async {
    final isDebt = type == DebtType.debt;
    await db.transactionsDao.updateTransaction(
      TransactionsCompanion.insert(
        id: const Value('disbursement'),
        accountId: 'acc1',
        type: isDebt ? TransactionType.income : TransactionType.expense,
        amount: principal,
        transactionDate: date,
        debtId: const Value('d1'),
      ),
      [
        TransactionItemsCompanion.insert(
          id: const Value('disbursement-item'),
          transactionId: 'disbursement',
          amount: principal,
        ),
      ],
    );
  }

  Future<Debt> readDebt() => (db.select(db.debts)..where((d) => d.id.equals('d1'))).getSingle();

  for (final type in DebtType.values) {
    final label = type == DebtType.debt ? 'debt (borrowed)' : 'loan (lent)';

    group('$label debt link', () {
      test('repayment reduces remaining and delete restores it', () async {
        await seedDebt(type);

        await addRepayment(type);
        var debt = await readDebt();
        expect(debt.remainingAmount, total - installment);
        expect(debt.status, DebtStatus.active);

        await db.transactionsDao.deleteTransaction('repayment-1');
        debt = await readDebt();
        expect(debt.remainingAmount, total);
        expect(debt.status, DebtStatus.active);
      });

      test('editing the disbursement date keeps the paid progress', () async {
        await seedDebt(type);
        await addRepayment(type);

        await editDisbursement(type);

        final debt = await readDebt();
        expect(debt.remainingAmount, total - installment);
        expect(debt.status, DebtStatus.active);
      });

      test('deleting the disbursement keeps the paid progress', () async {
        await seedDebt(type);
        await addRepayment(type);

        await db.transactionsDao.deleteTransaction('disbursement');

        final debt = await readDebt();
        expect(debt.remainingAmount, total - installment);
        expect(debt.status, DebtStatus.active);
      });

      test('editing a repayment date keeps the paid progress', () async {
        await seedDebt(type);
        await addRepayment(type);
        final isDebt = type == DebtType.debt;

        await db.transactionsDao.updateTransaction(
          TransactionsCompanion.insert(
            id: const Value('repayment-1'),
            accountId: 'acc1',
            type: isDebt ? TransactionType.expense : TransactionType.income,
            amount: installment,
            transactionDate: '2026-01-07T10:00:00',
            debtId: const Value('d1'),
          ),
          [TransactionItemsCompanion.insert(transactionId: 'repayment-1', amount: installment)],
        );

        final debt = await readDebt();
        expect(debt.remainingAmount, total - installment);
        expect(debt.status, DebtStatus.active);
      });

      test('editing the disbursement after full repayment keeps the debt paid', () async {
        await seedDebt(type);
        await addRepayment(type, amount: total);

        var debt = await readDebt();
        expect(debt.remainingAmount, 0);
        expect(debt.status, DebtStatus.paid);

        await editDisbursement(type);

        debt = await readDebt();
        expect(debt.remainingAmount, 0);
        expect(debt.status, DebtStatus.paid);
      });

      test('wallet balance stays correct after editing the disbursement', () async {
        await seedDebt(type);
        await addRepayment(type);

        await editDisbursement(type);

        final account = await (db.select(db.accounts)..where((a) => a.id.equals('acc1'))).getSingle();
        // Debt: +2.5m borrowed, -200k repaid = 2.3m.
        // Loan: -2.5m lent, +200k received = -2.3m.
        expect(account.balance, type == DebtType.debt ? 2300000 : -2300000);
      });
    });
  }
}
