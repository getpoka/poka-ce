import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/features/calendar/presentation/widgets/calendar_heat_palette.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

import '../../calendar_test_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  LocaleSettings.setLocale(AppLocale.en);

  group('CalendarHeatPalette', () {
    test('uses the sunken surface for empty days and stronger tints for busier days', () {
      final theme = lightTheme;
      expect(CalendarHeatPalette.background(theme, 0), theme.colors.app.surfaces.sunken);
      final alphas = [for (var i = 1; i <= 4; i++) CalendarHeatPalette.background(theme, i).a];
      expect(alphas, orderedEquals([...alphas]..sort()));
      expect(CalendarHeatPalette.background(theme, 9), CalendarHeatPalette.background(theme, 4));
    });

    test('switches text to the background color on dark tints', () {
      final theme = lightTheme;
      expect(CalendarHeatPalette.foreground(theme, 2), theme.colors.foreground);
      expect(CalendarHeatPalette.foreground(theme, 3), theme.colors.background);
      expect(CalendarHeatPalette.mutedForeground(theme, 1), theme.colors.mutedForeground);
      expect(CalendarHeatPalette.mutedForeground(theme, 4), isNot(theme.colors.mutedForeground));
    });
  });

  testWidgets('CalendarHeatLegend shows the scale and the scheduled marker', (tester) async {
    await tester.pumpWidget(calendarTestApp(const CalendarHeatLegend(showScheduled: true)));
    await tester.pumpAndSettle();

    expect(find.text('Less'), findsOneWidget);
    expect(find.text('More'), findsOneWidget);
    expect(find.text('Scheduled'), findsOneWidget);
    expect(find.byType(CalendarScheduledDot), findsOneWidget);
  });

  testWidgets('CalendarHeatLegend hides the scheduled marker by default', (tester) async {
    await tester.pumpWidget(calendarTestApp(const CalendarHeatLegend()));
    await tester.pumpAndSettle();

    expect(find.text('Scheduled'), findsNothing);
    expect(find.byType(CalendarScheduledDot), findsNothing);
  });
}
