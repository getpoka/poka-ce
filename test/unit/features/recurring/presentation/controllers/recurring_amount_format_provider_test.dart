import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:poka_ce/features/recurring/presentation/controllers/recurring_amount_format_provider.dart';
import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/domain/settings_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';

class _Settings extends SettingsNotifier {
  new(this.value);
  final SettingsModel? value;
  @override
  SettingsState build() => SettingsState(settings: value);
}

void main() {
  AmountFormat read(SettingsModel? settings) {
    final container = ProviderContainer(overrides: [settingsProvider.overrideWith(() => _Settings(settings))]);
    addTearDown(container.dispose);
    return container.read(recurringAmountFormatProvider('a1'));
  }

  test('uses the base currency', () {
    const kwd = CurrencyModel(id: 'c', name: 'Dinar', code: 'KWD', symbol: 'KD', precision: 3);
    expect(read(const SettingsModel(themeMode: 'system', baseCurrency: kwd)), (symbol: 'KD', precision: 3));
  });

  test('works before settings are loaded', () => expect(read(null), (symbol: null, precision: 0)));
}
