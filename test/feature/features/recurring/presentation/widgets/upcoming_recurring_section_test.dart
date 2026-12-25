import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/error/failure.dart';
import 'package:poka_ce/core/error/result.dart';
import 'package:poka_ce/features/recurring/domain/bill_reminder_service.dart';
import 'package:poka_ce/features/recurring/domain/recurring_model.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_amount_format_provider.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_occurrence_controller.dart';
import 'package:poka_ce/features/recurring/presentation/widgets/upcoming_recurring_section.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

class _MockController extends Mock implements RecurringOccurrenceController {}

class _MockReminders extends Mock implements BillReminderService {}

void main() {
  late _MockController controller;
  late _MockReminders reminders;

  final rent = RecurringTransactionModel(
    id: 'rent',
    accountId: 'a1',
    type: TransactionType.expense,
    amount: 1550,
    period: RecurringPeriod.monthly,
    nextDate: '2026-12-25',
    note: 'Rent',
    createdAt: DateTime.utc(2026),
    updatedAt: DateTime.utc(2026),
  );

  setUpAll(() {
    LocaleSettings.setLocaleSync(AppLocale.en);
    registerFallbackValue(rent);
  });
  setUp(() {
    controller = _MockController();
    reminders = _MockReminders();
    when(reminders.requestPermission).thenAnswer((_) async => true);
  });

  Future<void> pump(WidgetTester tester, {List<RecurringTransactionModel>? recurrings, int precision = 2}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          recurringOccurrenceControllerProvider.overrideWithValue(controller),
          billReminderServiceProvider.overrideWithValue(reminders),
          recurringAmountFormatProvider.overrideWith((ref, id) => (symbol: r'$', precision: precision)),
        ],
        child: MaterialApp(
          builder: (_, child) => FTheme(
            data: lightTheme,
            child: FToaster(child: child!),
          ),
          home: Scaffold(
            body: UpcomingRecurringSection(recurrings: recurrings ?? [rent], today: DateTime(2026, 12, 22)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester) async {
    await tester.tap(find.text('Rent'));
    await tester.pumpAndSettle();
  }

  void stubRecord(Result<bool, Failure> result) =>
      when(() => controller.record(any(), amount: any(named: 'amount'))).thenAnswer((_) async => result);

  testWidgets('takes no space when nothing is due', (tester) async {
    await pump(tester, recurrings: [rent.copyWith(nextDate: '2027-01-15')]);
    expect(find.text('NEXT 7 DAYS'), findsNothing);
  });

  testWidgets('shows the amount in the format of its account', (tester) async {
    await pump(tester);
    expect(find.text('NEXT 7 DAYS'), findsOneWidget);
    expect(find.textContaining('15.50'), findsOneWidget);
  });

  testWidgets('records the planned amount unchanged', (tester) async {
    stubRecord(const Success(true));
    await pump(tester);
    await open(tester);
    await tester.tap(find.byKey(const Key('occurrence-record')));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    verify(() => controller.record(rent, amount: 1550)).called(1);
    verify(reminders.requestPermission).called(1);
    expect(find.byKey(const Key('occurrence-record')), findsNothing);
    await tester.pumpAndSettle(const Duration(seconds: 10));
  });

  testWidgets('records an adjusted amount in minor units', (tester) async {
    stubRecord(const Success(true));
    await pump(tester, precision: 3);
    await open(tester);
    await tester.enterText(find.byType(EditableText), '2.125');
    await tester.tap(find.byKey(const Key('occurrence-record')));
    await tester.pumpAndSettle(const Duration(seconds: 10));
    verify(() => controller.record(rent, amount: 2125)).called(1);
  });

  testWidgets('does not record an empty amount', (tester) async {
    await pump(tester);
    await open(tester);
    await tester.enterText(find.byType(EditableText), '');
    await tester.tap(find.byKey(const Key('occurrence-record')));
    await tester.pumpAndSettle();
    expect(find.text('Amount must be greater than 0'), findsOneWidget);
    verifyNever(() => controller.record(any(), amount: any(named: 'amount')));
  });

  testWidgets('stays open and shows why recording failed', (tester) async {
    stubRecord(const ErrorResult(DatabaseFailure('disk full')));
    await pump(tester);
    await open(tester);
    await tester.tap(find.byKey(const Key('occurrence-record')));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('disk full'), findsOneWidget);
    expect(find.byKey(const Key('occurrence-record')), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 10));
  });

  testWidgets('skips and offers to undo', (tester) async {
    when(() => controller.skip(any())).thenAnswer((_) async => const Success(true));
    when(() => controller.nextDateOf(any())).thenAnswer((_) async => '2027-01-25');
    when(() => controller.undoSkip(any(), skippedTo: any(named: 'skippedTo')))
        .thenAnswer((_) async => const Success(true));
    await pump(tester);
    await open(tester);
    await tester.tap(find.byKey(const Key('occurrence-skip')));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Skipped until Jan 25'), findsOneWidget);

    await tester.tap(find.text(t.common.undo));
    await tester.pump(const Duration(milliseconds: 600));
    verify(() => controller.undoSkip(rent, skippedTo: '2027-01-25')).called(1);
    await tester.pumpAndSettle(const Duration(seconds: 10));
  });

  testWidgets('fits a long name and amount on a narrow screen', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final long = rent.copyWith(note: 'Apartment rent including parking and water ' * 2, amount: 999999999999);
    await pump(
      tester,
      recurrings: [
        long,
        rent.copyWith(id: 'r2'),
      ],
    );
    await tester.tap(find.text(long.note!.trim()));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('occurrence-record')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
