import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';

/// Symbol and ISO 4217 decimals used to show and enter amounts.
typedef AmountFormat = ({String? symbol, int precision});

/// How amounts of a schedule on the given account id are shown and entered.
///
/// Can be overridden in the root ProviderScope.
final ProviderFamily<AmountFormat, String> recurringAmountFormatProvider = Provider.family<AmountFormat, String>((
  ref,
  accountId,
) {
  final currency = ref.watch(settingsProvider).settings?.baseCurrency;
  return (symbol: currency?.symbol, precision: currency?.precision ?? 0);
});
