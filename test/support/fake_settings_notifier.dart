import 'package:poka_ce/features/settings/domain/currency_model.dart';
import 'package:poka_ce/features/settings/domain/settings_model.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';

/// Rupiah, a currency without decimals.
const idr = CurrencyModel(id: 'idr', code: 'IDR', symbol: 'Rp', name: 'Rupiah', precision: 0);

/// US dollar, stored in cents.
const usd = CurrencyModel(id: 'usd', code: 'USD', symbol: r'$', name: 'US Dollar', precision: 2);

/// Settings with a fixed base currency, for widget tests that format amounts.
class FakeSettingsNotifier extends SettingsNotifier {
  FakeSettingsNotifier([this.currency = idr]);

  final CurrencyModel currency;

  @override
  SettingsState build() => SettingsState(
    settings: SettingsModel(themeMode: 'light', baseCurrency: currency),
  );
}
