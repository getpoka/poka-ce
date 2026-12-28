import 'package:flutter_test/flutter_test.dart';
import 'package:poka_ce/core/enums.dart';
import 'package:poka_ce/core/extensions/type_label_extension.dart';
import 'package:poka_ce/i18n/strings.g.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

  test('labels follow the app language', () {
    LocaleSettings.setLocaleSync(AppLocale.en);
    expect(AccountType.values.map((type) => type.label), ['Assets', 'Liability', 'Goals']);
    expect(CategoryType.values.map((type) => type.label), ['Income', 'Expense']);

    LocaleSettings.setLocaleSync(AppLocale.id);
    expect(AccountType.values.map((type) => type.label), ['Aset', 'Liabilitas', 'Target Tabungan']);
    expect(CategoryType.values.map((type) => type.label), ['Pemasukan', 'Pengeluaran']);
  });
}
