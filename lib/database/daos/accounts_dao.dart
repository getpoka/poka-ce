import 'package:drift/drift.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/database/database.dart';
import 'package:poka_ce/database/tables/accounts_table.dart';
import 'package:poka_ce/database/tables/categories_table.dart';

part 'accounts_dao.g.dart';

/// Data Access Object for [Accounts] and [AccountCategories] tables.
@DriftAccessor(tables: [Accounts, AccountCategories, Categories])
class AccountsDao extends DatabaseAccessor<AppDatabase> with _$AccountsDaoMixin {
  /// Creates an [AccountsDao] attached to [attachedDatabase].
  new(super.attachedDatabase);

  /// Retrieves all accounts regardless of active status.
  Future<List<Account>> getAllAccounts() => select(accounts).get();

  /// Retrieves only accounts marked as active.
  Future<List<Account>> getActiveAccounts() => (select(accounts)..where((t) => t.isActive.equals(true))).get();

  /// Observes all accounts reactively.
  Stream<List<Account>> watchAllAccounts() => select(accounts).watch();

  /// Retrieves an account by its unique [id].
  Future<Account?> getAccount(String id) => (select(accounts)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Inserts a new account record.
  Future<int> insertAccount(AccountsCompanion account) => into(accounts).insert(account);

  /// Replaces an existing account record.
  Future<bool> updateAccount(AccountsCompanion account) => update(accounts).replace(account);

  /// Soft-deactivates an account by setting `isActive` to false.
  Future<int> deactivateAccount(String id) =>
      (update(accounts)..where((t) => t.id.equals(id))).write(const AccountsCompanion(isActive: Value(false)));

  /// Permanently deletes an account, its pockets and their transactions.
  ///
  /// Transfers with a remaining account disappear with the deleted side. Their
  /// effect moves into that account's initial balance, so its current balance
  /// does not change and still equals the initial balance plus its transactions.
  Future<int> deleteAccount(String id) {
    return transaction(() async {
      final pockets = await (select(accounts)..where((t) => t.parentId.equals(id))).get();
      final removedIds = {id, ...pockets.map((p) => p.id)};

      final transactions = attachedDatabase.transactions;
      final transfers =
          await (select(transactions)..where(
                (t) =>
                    t.type.equalsValue(TransactionType.transfer) &
                    (t.accountId.isIn(removedIds) | t.destinationAccountId.isIn(removedIds)),
              ))
              .get();

      final adjustments = <String, int>{};
      for (final transfer in transfers) {
        final sourceId = transfer.accountId;
        final destinationId = transfer.destinationAccountId;
        if (!removedIds.contains(sourceId)) {
          adjustments[sourceId] = (adjustments[sourceId] ?? 0) - transfer.amount;
        } else if (destinationId != null && !removedIds.contains(destinationId)) {
          adjustments[destinationId] = (adjustments[destinationId] ?? 0) + transfer.amount;
        }
      }
      for (final MapEntry(key: accountId, value: adjustment) in adjustments.entries) {
        await (update(accounts)..where((t) => t.id.equals(accountId))).write(
          AccountsCompanion.custom(initialBalance: accounts.initialBalance + Constant(adjustment)),
        );
      }

      // A scheduled transfer without a destination would take money out of the
      // source account and put it nowhere.
      final recurring = attachedDatabase.recurringTransactions;
      await (update(recurring)
            ..where((t) => t.type.equalsValue(TransactionType.transfer) & t.destinationAccountId.isIn(removedIds)))
          .write(const RecurringTransactionsCompanion(isActive: Value(false)));

      return await (delete(accounts)..where((t) => t.id.equals(id))).go();
    });
  }

  /// Updates display sorting order for multiple accounts in a single batch.
  Future<void> updateAccountsSort(List<Account> sortedAccounts) async {
    await batch((batch) {
      for (final account in sortedAccounts) {
        batch.update(accounts, AccountsCompanion(sort: Value(account.sort)), where: (t) => t.id.equals(account.id));
      }
    });
  }

  /// Atomically replaces the category whitelist for an account.
  Future<void> setAccountCategories(String accountId, List<String> categoryIds) async {
    return await transaction(() async {
      // Clear existing restrictions before re-inserting the new whitelist
      await (delete(accountCategories)..where((t) => t.accountId.equals(accountId))).go();

      for (final catId in categoryIds) {
        await into(accountCategories)
            .insert(AccountCategoriesCompanion.insert(accountId: accountId, categoryId: catId));
      }
    });
  }

  /// Retrieves category IDs whitelisted for [accountId].
  Future<List<String>> getAccountCategories(String accountId) async {
    final query = select(accountCategories)..where((t) => t.accountId.equals(accountId));
    final rows = await query.get();
    return rows.map((r) => r.categoryId).toList();
  }

  /// Retrieves a map of account IDs to their whitelisted category IDs.
  Future<Map<String, List<String>>> getAllAccountCategoriesMap() async {
    final rows = await select(accountCategories).get();
    final map = <String, List<String>>{};
    for (final row in rows) {
      map.putIfAbsent(row.accountId, () => []).add(row.categoryId);
    }
    return map;
  }
}
