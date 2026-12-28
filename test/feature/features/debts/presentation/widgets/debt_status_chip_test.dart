import 'package:flutter_test/flutter_test.dart';
import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/features/debts/presentation/widgets/debt_status_chip.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

  testWidgets('shows the status in the app language', (tester) async {
    LocaleSettings.setLocaleSync(AppLocale.id);
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          builder: (context, child) => FTheme(data: lightTheme, child: child!),
          home: const Column(
            children: [
              DebtStatusChip(status: DebtStatus.active),
              DebtStatusChip(status: DebtStatus.paid),
            ],
          ),
        ),
      ),
    );

    expect(find.text('AKTIF'), findsOneWidget);
    expect(find.text('LUNAS'), findsOneWidget);
  });
}
