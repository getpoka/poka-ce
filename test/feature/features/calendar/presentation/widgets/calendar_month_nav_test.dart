import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_month_nav.dart';
import 'package:poka_ce/i18n/strings.g.dart';

import '../../calendar_test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  Widget build({required bool isCurrentMonth, required List<String> calls}) => calendarTestApp(
    CalendarMonthNav(
      focusedMonth: DateTime(2025, 3),
      selectedDate: DateTime(2025, 3, 5),
      isCurrentMonth: isCurrentMonth,
      onPrev: () => calls.add('prev'),
      onNext: () => calls.add('next'),
      onJump: (date) => calls.add('jump:${date.day}'),
      onToday: () => calls.add('today'),
    ),
  );

  testWidgets('shows the month and calls prev and next', (tester) async {
    final calls = <String>[];
    await tester.pumpWidget(build(isCurrentMonth: true, calls: calls));
    await tester.pumpAndSettle();

    expect(find.text('March 2025'), findsOneWidget);
    expect(find.text(t.transactions.backToToday), findsNothing);

    await tester.tap(find.byKey(const ValueKey('calendar_prev_month')));
    await tester.tap(find.byKey(const ValueKey('calendar_next_month')));
    expect(calls, ['prev', 'next']);
  });

  testWidgets('offers back to today outside the current month', (tester) async {
    final calls = <String>[];
    await tester.pumpWidget(build(isCurrentMonth: false, calls: calls));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('calendar_back_to_today')));
    expect(calls, ['today']);
  });
}
