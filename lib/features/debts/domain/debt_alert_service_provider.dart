import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/core/extensions/num_extension.dart';
import 'package:poka_ce/features/debts/domain/debt_alert_service.dart';
import 'package:poka_ce/features/settings/data/settings_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debt_alert_service_provider.g.dart';

/// Provides a singleton instance of [DebtAlertService] injected with the debt repository and base currency.
@riverpod
DebtAlertService debtAlertService(Ref ref) {
  final repo = ref.watch(debtRepositoryProvider);
  final settingsRepo = ref.watch(settingsRepositoryProvider);
  return DebtAlertService(
    debtRepository: repo,
    formatAmount: (minorUnits) async {
      final settings = await settingsRepo.getSettings();
      return minorUnits.toCurrencyFormat(
        symbol: settings.baseCurrency?.symbol ?? '',
        precision: settings.baseCurrency?.precision ?? 0,
        locale: settings.numberFormat,
      );
    },
  );
}
