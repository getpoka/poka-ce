import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:ui';

import 'package:excel/excel.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/core/utils/logger.dart';
import 'package:poka_ce/features/accounts/domain/account_model.dart';
import 'package:poka_ce/features/accounts/domain/i_account_repository.dart';
import 'package:poka_ce/features/categories/domain/category_model.dart';
import 'package:poka_ce/features/categories/domain/i_category_repository.dart';
import 'package:poka_ce/features/settings/data/settings_repository.dart';
import 'package:poka_ce/features/transactions/domain/i_transaction_repository.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';
import 'package:share_plus/share_plus.dart';

/// Provider for [ExcelExportService].
final excelExportServiceProvider = Provider<ExcelExportService>((ref) {
  final txRepo = ref.watch(transactionRepositoryProvider);
  final accRepo = ref.watch(accountRepositoryProvider);
  final catRepo = ref.watch(categoryRepositoryProvider);
  final settingsRepo = ref.watch(settingsRepositoryProvider);
  return ExcelExportService(
    transactionRepository: txRepo,
    accountRepository: accRepo,
    categoryRepository: catRepo,
    resolvePrecision: (_) => settingsRepo.getSettings().then((s) => s.baseCurrency?.precision ?? 0),
  );
});

/// Service responsible for exporting transactions, accounts, and categories
/// to a formatted multi-sheet Excel (.xlsx) file and sharing it natively.
class ExcelExportService {
  /// Creates an [ExcelExportService].
  const new({
    required this._transactionRepository,
    required this._accountRepository,
    required this._categoryRepository,
    required this._resolvePrecision,
  });

  final ITransactionRepository _transactionRepository;
  final IAccountRepository _accountRepository;
  final ICategoryRepository _categoryRepository;

  /// Returns the ISO 4217 decimal exponent for the amounts of an account.
  final Future<int> Function(String accountId) _resolvePrecision;

  /// Generates the Excel workbook and writes it to a temporary file.
  Future<Result<File, Failure>> exportToFile() async {
    try {
      final txResult = await _transactionRepository.getTransactions();
      if (txResult is ErrorResult<List<TransactionModel>, Failure>) {
        return ErrorResult<File, Failure>(txResult.error);
      }
      final transactions = (txResult as Success<List<TransactionModel>, Failure>).value;

      final accResult = await _accountRepository.getAccounts();
      if (accResult is ErrorResult<List<AccountModel>, Failure>) {
        return ErrorResult<File, Failure>(accResult.error);
      }
      final accounts = (accResult as Success<List<AccountModel>, Failure>).value;

      final catResult = await _categoryRepository.getCategories();
      if (catResult is ErrorResult<List<CategoryModel>, Failure>) {
        return ErrorResult<File, Failure>(catResult.error);
      }
      final categories = (catResult as Success<List<CategoryModel>, Failure>).value;

      final accountsMap = <String, AccountModel>{for (final acc in accounts) acc.id: acc};

      final categoriesMap = <String, CategoryModel>{for (final cat in categories) cat.id: cat};

      final excel = Excel.createExcel();

      // 1. Sheet: Transactions
      final txSheet = excel['Transactions']
        ..appendRow([
          TextCellValue('ID'),
          TextCellValue('Date'),
          TextCellValue('Type'),
          TextCellValue('Account'),
          TextCellValue('Destination Account'),
          TextCellValue('Category'),
          TextCellValue('Amount'),
          TextCellValue('Allocation'),
          TextCellValue('Note'),
        ]);

      final dateFormatter = DateFormat('yyyy-MM-dd HH:mm');
      for (final tx in transactions) {
        final dateStr = dateFormatter.format(DateTime.parse(tx.transactionDate));
        final precision = await _resolvePrecision(tx.accountId);
        final accountName = accountsMap[tx.accountId]?.name ?? tx.accountId;
        final destName = tx.destinationAccountId != null
            ? (accountsMap[tx.destinationAccountId]?.name ?? tx.destinationAccountId!)
            : '';

        if (tx.items.isNotEmpty) {
          for (final item in tx.items) {
            final catName = categoriesMap[item.categoryId]?.name ?? '';
            final allocationStr = item.allocation?.name ?? '';
            final noteStr = item.note ?? tx.note ?? '';

            txSheet.appendRow([
              TextCellValue(tx.id),
              TextCellValue(dateStr),
              TextCellValue(tx.type.name),
              TextCellValue(accountName),
              TextCellValue(destName),
              TextCellValue(catName),
              _amountCell(item.amount, precision),
              TextCellValue(allocationStr),
              TextCellValue(noteStr),
            ]);
          }
        } else {
          txSheet.appendRow([
            TextCellValue(tx.id),
            TextCellValue(dateStr),
            TextCellValue(tx.type.name),
            TextCellValue(accountName),
            TextCellValue(destName),
            TextCellValue(''),
            _amountCell(tx.amount, precision),
            TextCellValue(''),
            TextCellValue(tx.note ?? ''),
          ]);
        }
      }

      // 2. Sheet: Accounts
      final accSheet = excel['Accounts']
        ..appendRow([
          TextCellValue('ID'),
          TextCellValue('Name'),
          TextCellValue('Type'),
          TextCellValue('Balance'),
          TextCellValue('Initial Balance'),
        ]);

      for (final acc in accounts) {
        final precision = await _resolvePrecision(acc.id);
        accSheet.appendRow([
          TextCellValue(acc.id),
          TextCellValue(acc.name),
          TextCellValue(acc.type.name),
          _amountCell(acc.balance, precision),
          _amountCell(acc.initialBalance, precision),
        ]);
      }

      // 3. Sheet: Categories
      final catSheet = excel['Categories']
        ..appendRow([
          TextCellValue('ID'),
          TextCellValue('Name'),
          TextCellValue('Type'),
          TextCellValue('Parent Category'),
        ]);

      for (final cat in categories) {
        final parentName = cat.parentId != null ? (categoriesMap[cat.parentId]?.name ?? '') : '';
        catSheet.appendRow([
          TextCellValue(cat.id),
          TextCellValue(cat.name),
          TextCellValue(cat.type.name),
          TextCellValue(parentName),
        ]);
      }

      // Remove default empty Sheet1 if present
      if (excel.sheets.containsKey('Sheet1')) {
        excel.delete('Sheet1');
      }
      excel.setDefaultSheet('Transactions');

      final bytes = await Isolate.run(excel.encode);
      if (bytes == null) {
        return const ErrorResult<File, Failure>(UnexpectedFailure('Failed to encode Excel file'));
      }

      // Clean up previous exports before generating a new one to prevent disk accumulation
      await cleanupOldExports();

      final tempDir = await getTemporaryDirectory();
      final exportDir = Directory(p.join(tempDir.path, 'exports'));
      if (!exportDir.existsSync()) {
        await exportDir.create(recursive: true);
      }

      final fileFormatter = DateFormat('yyyyMMdd-HHmmss');
      final filePath = p.join(exportDir.path, 'poka-export-${fileFormatter.format(DateTime.now())}.xlsx');
      final file = File(filePath);
      await file.writeAsBytes(bytes);

      return Success<File, Failure>(file);
    } on Exception catch (e, st) {
      talker.handle(e, st, 'ExcelExportService.exportToFile');
      return ErrorResult<File, Failure>(UnexpectedFailure(e.toString()));
    }
  }

  /// Writes stored minor units as a number in major units (1250 at precision 2 is 12.5).
  CellValue _amountCell(int minorUnits, int precision) {
    if (precision <= 0) return IntCellValue(minorUnits);
    return DoubleCellValue(minorUnits / math.pow(10, precision));
  }

  /// Cleans up any previously exported Excel files from the temporary export directory.
  Future<void> cleanupOldExports() async {
    try {
      final tempDir = await getTemporaryDirectory();
      final exportDir = Directory(p.join(tempDir.path, 'exports'));
      if (exportDir.existsSync()) {
        await exportDir.delete(recursive: true);
      }
    } on Exception catch (e, st) {
      talker.warning('Failed to cleanup old exports', e, st);
    }
  }

  /// Exports data to an Excel file and presents the native sharing sheet.
  Future<Result<File, Failure>> exportAndShare({Rect? sharePositionOrigin}) async {
    final exportResult = await exportToFile();
    if (exportResult is ErrorResult<File, Failure>) {
      return exportResult;
    }
    final file = (exportResult as Success<File, Failure>).value;
    try {
      // We use Share.shareXFiles for cross-platform stability
      // ignore: deprecated_member_use
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet')],
        sharePositionOrigin: sharePositionOrigin != null
            ? Rect.fromCenter(center: sharePositionOrigin.center, width: 1, height: 1)
            : null,
      );

      // Schedule delayed cleanup of the exported file to allow the external app
      // ample time to read the file stream via FileProvider without lingering indefinitely.
      unawaited(
        Future.delayed(const Duration(minutes: 2), () async {
          try {
            if (file.existsSync()) {
              await file.delete();
            }
          } on Exception catch (_) {
            // Ignore if file was already deleted or inaccessible
          }
        }),
      );

      return Success<File, Failure>(file);
    } on Exception catch (e, st) {
      talker.handle(e, st, 'ExcelExportService.exportAndShare');
      return ErrorResult<File, Failure>(UnexpectedFailure(e.toString()));
    }
  }
}
