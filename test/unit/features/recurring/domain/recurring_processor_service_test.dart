import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/recurring/domain/i_recurring_repository.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/domain/recurring_processor_service.dart';
import 'package:poka_ce/features/transactions/domain/i_transaction_repository.dart';
import 'package:poka_ce/features/transactions/domain/transaction_model.dart';

class MockRecurringRepository extends Mock implements IRecurringRepository {}

class MockTransactionRepository extends Mock implements ITransactionRepository {}

class FakeTransactionModel extends Fake implements TransactionModel {}

class FakeRecurringTransactionModel extends Fake implements RecurringTransactionModel {}

void main() {
  late MockRecurringRepository recurringRepo;
  late MockTransactionRepository transactionRepo;
  late RecurringProcessorService service;

  setUpAll(() {
    registerFallbackValue(<String>{});
    registerFallbackValue(<TransactionType>{});
    registerFallbackValue(FakeTransactionModel());
    registerFallbackValue(FakeRecurringTransactionModel());
  });

  setUp(() {
    recurringRepo = MockRecurringRepository();
    transactionRepo = MockTransactionRepository();
    when(
      () => transactionRepo.watchTransactions(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        accountIds: any(named: 'accountIds'),
        categoryIds: any(named: 'categoryIds'),
        types: any(named: 'types'),
        debtIds: any(named: 'debtIds'),
        recurringIds: any(named: 'recurringIds'),
      ),
    ).thenAnswer((_) => Stream.value(const Success([])));
    service = RecurringProcessorService(recurringRepository: recurringRepo, transactionRepository: transactionRepo);
  });

  final testDate = DateTime.utc(2023, 10, 10);
  final testRecurring = RecurringTransactionModel(
    id: 'r1',
    accountId: 'a1',
    categoryId: 'c1',
    type: TransactionType.expense,
    amount: 100,
    period: RecurringPeriod.monthly,
    nextDate: '2023-10-10',
    createdAt: testDate,
    updatedAt: testDate,
  );

  group('RecurringProcessorService', () {
    test('run returns ErrorResult when getDueRecurringTransactions fails', () async {
      when(() => recurringRepo.getDueRecurringTransactions(any()))
          .thenAnswer((_) async => const ErrorResult(DatabaseFailure('fail')));

      final result = await service.run(testDate);

      expect(result, isA<ErrorResult>());
      expect((result as ErrorResult).error.message, 'fail');
    });

    test('run returns 0 when no recurring transactions are due', () async {
      when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => const Success([]));

      final result = await service.run(testDate);

      expect(result, isA<Success<int, Failure>>());
      expect((result as Success).value, 0);
    });

    test('run processes due transactions and advances nextDate', () async {
      when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([testRecurring]));
      when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
      when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

      final result = await service.run(testDate);

      expect(result, isA<Success>());
      expect((result as Success).value, 1);

      verify(() => transactionRepo.createTransaction(any())).called(1);
      final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
      final updatedRecurring = captured.first as RecurringTransactionModel;

      // Check if nextDate advanced by a month
      expect(updatedRecurring.nextDate, '2023-11-10');
    });

    test('run handles transaction creation failure', () async {
      when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([testRecurring]));
      when(() => transactionRepo.createTransaction(any()))
          .thenAnswer((_) async => const ErrorResult(DatabaseFailure('tx_fail')));

      final result = await service.run(testDate);

      expect(result, isA<Success>());
      expect((result as Success).value, 0); // 0 successful

      verify(() => transactionRepo.createTransaction(any())).called(1);
      verifyNever(() => recurringRepo.updateRecurring(any()));
    });

    test('run handles update recurring failure but still counts as success', () async {
      when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([testRecurring]));
      when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
      when(() => recurringRepo.updateRecurring(any()))
          .thenAnswer((_) async => const ErrorResult(DatabaseFailure('update_fail')));

      final result = await service.run(testDate);

      expect(result, isA<Success>());
      expect((result as Success).value, 1); // still considered 1 because tx created

      verify(() => transactionRepo.createTransaction(any())).called(1);
      verify(() => recurringRepo.updateRecurring(any())).called(1);
    });

    group('Period Advancements', () {
      test('Daily advancement', () async {
        final daily = testRecurring.copyWith(period: RecurringPeriod.daily);
        when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([daily]));
        when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
        when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

        await service.run(testDate);

        final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
        expect((captured.first as RecurringTransactionModel).nextDate, '2023-10-11');
      });

      test('Weekly advancement', () async {
        final weekly = testRecurring.copyWith(period: RecurringPeriod.weekly);
        when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([weekly]));
        when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
        when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

        await service.run(testDate);

        final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
        expect((captured.first as RecurringTransactionModel).nextDate, '2023-10-17');
      });

      test('Yearly advancement', () async {
        final yearly = testRecurring.copyWith(period: RecurringPeriod.yearly);
        when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([yearly]));
        when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
        when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

        await service.run(testDate);

        final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
        expect((captured.first as RecurringTransactionModel).nextDate, '2024-10-10');
      });

      test('Monthly advancement clamps days when target month has fewer days', () async {
        final jan31 = DateTime.utc(2023, 1, 31);
        final recurring = testRecurring.copyWith(period: RecurringPeriod.monthly, nextDate: '2023-01-31');
        when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([recurring]));
        when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
        when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

        await service.run(jan31);

        final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
        // 2023 is non-leap year, February has 28 days -> must be Feb 28, not March
        expect((captured.first as RecurringTransactionModel).nextDate, '2023-02-28');
      });

      test('Yearly advancement clamps leap day (Feb 29) to Feb 28 in non-leap year', () async {
        final leapDay = DateTime.utc(2024, 2, 29);
        final recurring = testRecurring.copyWith(period: RecurringPeriod.yearly, nextDate: '2024-02-29');
        when(() => recurringRepo.getDueRecurringTransactions(any())).thenAnswer((_) async => Success([recurring]));
        when(() => transactionRepo.createTransaction(any())).thenAnswer((_) async => const Success(null));
        when(() => recurringRepo.updateRecurring(any())).thenAnswer((_) async => const Success(null));

        await service.run(leapDay);

        final captured = verify(() => recurringRepo.updateRecurring(captureAny())).captured;
        expect((captured.first as RecurringTransactionModel).nextDate, '2025-02-28');
      });
    });
  });

  group('RecurringProcessorService.advance', () {
    test('advances by each period with month-end clamping', () {
      expect(RecurringProcessorService.advance('2025-01-31', RecurringPeriod.daily), '2025-02-01');
      expect(RecurringProcessorService.advance('2025-01-31', RecurringPeriod.weekly), '2025-02-07');
      expect(RecurringProcessorService.advance('2025-01-31', RecurringPeriod.monthly), '2025-02-28');
      expect(RecurringProcessorService.advance('2025-12-15', RecurringPeriod.monthly), '2026-01-15');
      expect(RecurringProcessorService.advance('2024-02-29', RecurringPeriod.yearly), '2025-02-28');
    });
  });

  group('resolveAnchorDay', () {
    test('returns to the real day after a short month', () {
      expect(
        RecurringProcessorService.resolveAnchorDay('2026-02-28', RecurringPeriod.monthly, {'2025-12-31', '2026-01-31'}),
        31,
      );
      expect(RecurringProcessorService.resolveAnchorDay('2026-02-28', RecurringPeriod.monthly, {'2026-01-30'}), 30);
    });

    test('keeps a schedule that is really on the 28th or 30th', () {
      expect(RecurringProcessorService.resolveAnchorDay('2026-02-28', RecurringPeriod.monthly, {'2026-01-28'}), 28);
      expect(RecurringProcessorService.resolveAnchorDay('2026-04-30', RecurringPeriod.monthly, {'2026-03-28'}), 30);
      expect(RecurringProcessorService.resolveAnchorDay('2026-02-28', RecurringPeriod.monthly, {}), 28);
    });

    test('finds 29 February through several common years', () {
      expect(
        RecurringProcessorService.resolveAnchorDay('2027-02-28', RecurringPeriod.yearly, {
          '2024-02-29',
          '2025-02-28',
          '2026-02-28',
        }),
        29,
      );
    });
  });

  test('advance keeps the anchor day and crosses daylight-saving changes', () {
    expect(RecurringProcessorService.advance('2026-02-28', RecurringPeriod.monthly, anchorDay: 31), '2026-03-31');
    expect(RecurringProcessorService.advance('2027-02-28', RecurringPeriod.yearly, anchorDay: 29), '2028-02-29');
    // Clocks go back on this date in the United States.
    expect(RecurringProcessorService.advance('2026-11-01', RecurringPeriod.daily), '2026-11-02');
    expect(RecurringProcessorService.advance('2026-10-26', RecurringPeriod.weekly), '2026-11-02');
  });
}
