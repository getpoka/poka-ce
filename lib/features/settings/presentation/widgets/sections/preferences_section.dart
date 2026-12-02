import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/providers/multi_currency_provider.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/features/settings/presentation/sheets/currency_picker_sheet.dart';
import 'package:poka_ce/features/settings/presentation/sheets/language_picker_sheet.dart';
import 'package:poka_ce/features/settings/presentation/sheets/number_format_picker_sheet.dart';
import 'package:poka_ce/features/settings/presentation/sheets/theme_picker_sheet.dart';
import 'package:poka_ce/features/settings/presentation/widgets/settings_menu_item.dart';
import 'package:poka_ce/features/settings/presentation/widgets/settings_menu_section.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/shared/widgets/poka_toast.dart';
import 'package:poka_ce/theme/theme.dart';

class PreferencesSection extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMultiCurrency = ref.watch(isMultiCurrencyProvider);
    final settingsState = ref.watch(settingsProvider);
    final currentCurrency = settingsState.settings?.baseCurrency?.code ?? context.t.settings.notSet;
    final currentTheme = settingsState.settings?.themeMode ?? 'system';
    final currentLanguage = settingsState.settings?.language ?? 'system';
    final currentNumberFormat = settingsState.settings?.numberFormat ?? 'system';

    final transactionsAsync = ref.watch(recentTransactionsStreamProvider);
    final hasTransactions = transactionsAsync.value?.isNotEmpty ?? false;
    final isCurrencyLocked = !isMultiCurrency && hasTransactions;

    return SettingsMenuSection(
      title: context.t.settings.preferences,
      items: [
        SettingsMenuItem(
          title: context.t.settings.theme,
          subtitle: currentTheme == 'system'
              ? context.t.settings.system
              : (currentTheme == 'light' ? context.t.settings.themeLight : context.t.settings.themeDark),
          icon: FPhosphorIcons.palette,
          onTap: () async {
            final selected = await showThemePickerSheet(context, currentTheme);
            if (selected != null) {
              await ref.read(settingsProvider.notifier).setThemeMode(selected);
            }
          },
        ),
        SettingsMenuItem(
          title: context.t.settings.language,
          subtitle: switch (currentLanguage) {
            'id' => context.t.settings.indonesia,
            'ms' => context.t.settings.malay,
            'vi' => context.t.settings.vietnam,
            'en' => context.t.settings.english,
            'ru' => context.t.settings.russian,
            'es' => context.t.settings.spanish,
            'pt' => context.t.settings.portuguese,
            'de' => context.t.settings.german,
            _ => context.t.settings.system,
          },
          icon: FPhosphorIcons.translate,
          onTap: () async {
            final selected = await showLanguagePickerSheet(context, currentLanguage);
            if (selected != null) {
              await ref.read(settingsProvider.notifier).setLanguage(selected);
            }
          },
        ),
        SettingsMenuItem(
          title: context.t.settings.baseCurrency,
          subtitle: currentCurrency,
          icon: FPhosphorIcons.currencyDollar,
          enabled: !isCurrencyLocked,
          trailing: isCurrencyLocked ? Icon(FPhosphorIcons.lock, color: context.theme.colors.mutedForeground) : null,
          onTap: () async {
            var locked = isCurrencyLocked;
            if (!locked && !isMultiCurrency) {
              final txResult = await ref.read(transactionRepositoryProvider).getTransactions();
              txResult.fold((txs) {
                if (txs.isNotEmpty) locked = true;
              }, (_) {});
            }

            if (locked) {
              if (!context.mounted) return;
              final onLockedTap = ref.read(lockedCurrencyTapHandlerProvider);
              if (onLockedTap != null) {
                await onLockedTap(context);
                return;
              }
              showPokaToast(
                context: context,
                title: Text(context.t.settings.currencyLockedToast),
                variant: FToastVariant.destructive,
              );
              return;
            }

            final currencies = await ref.read(settingsProvider.notifier).getAvailableCurrencies();
            if (!context.mounted) return;
            final selected = await showCurrencyPickerSheet(context, currencies, settingsState.settings?.baseCurrency);
            if (selected != null) {
              await ref.read(settingsProvider.notifier).setBaseCurrency(selected.id);
            }
          },
        ),
        SettingsMenuItem(
          title: context.t.settings.numberFormat,
          subtitle: currentNumberFormat == 'system'
              ? context.t.settings.formatSystem
              : (currentNumberFormat == 'id_ID'
                    ? context.t.settings.formatId
                    : (currentNumberFormat == 'en_US' ? context.t.settings.formatUs : context.t.settings.formatFr)),
          icon: FPhosphorIcons.hash,
          onTap: () async {
            final selected = await showNumberFormatPickerSheet(context, currentNumberFormat);
            if (selected != null) {
              await ref.read(settingsProvider.notifier).setNumberFormat(selected);
            }
          },
        ),
      ],
    );
  }
}
