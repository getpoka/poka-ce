import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalCupertinoLocalizations, GlobalMaterialLocalizations;
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/router/router.dart';
import 'package:poka_ce/core/services/quick_actions_service.dart';
import 'package:poka_ce/features/backup/domain/backup_reminder_service.dart';
import 'package:poka_ce/features/debts/domain/debt_alert_service_provider.dart';
import 'package:poka_ce/features/settings/presentation/controllers/app_lock_controller.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/features/transactions/data/excel_export_service.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// Root widget for Poka CE.
class PokaApp extends HookConsumerWidget {
  /// Creates the root widget. [now] replaces the system clock in tests.
  const new({super.key, this.now});

  /// Clock used to measure how long the app stayed in the background.
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final settingsState = ref.watch(settingsProvider);

    // ── App Lock Background Grace Period (1 minute) ──────────────────────────
    final lastBackgroundedAt = useRef<DateTime?>(null);
    final getCurrentTime = now ?? DateTime.now;

    // Frames stop while the app is hidden or paused, so this has to react to the
    // lifecycle event itself: an effect tied to a rebuild never sees those states.
    useOnAppLifecycleStateChange((previous, current) {
      if (current == AppLifecycleState.paused || current == AppLifecycleState.hidden) {
        // `hidden` also fires on the way back, so keep the first timestamp.
        lastBackgroundedAt.value ??= getCurrentTime();
      } else if (current == AppLifecycleState.resumed) {
        final backgroundedAt = lastBackgroundedAt.value;
        if (backgroundedAt == null) return;
        lastBackgroundedAt.value = null;

        final elapsed = getCurrentTime().difference(backgroundedAt);
        final isSuppressed = ref.read(appLockSuppressionProvider);
        if (!isSuppressed && elapsed >= const Duration(minutes: 1)) {
          ref.read(appLockControllerProvider.notifier).lock();
        }
      }
    });

    var themeMode = ThemeMode.system;
    switch (settingsState.settings?.themeMode) {
      case 'light':
        themeMode = ThemeMode.light;
      case 'dark':
        themeMode = ThemeMode.dark;
    }

    // Sync language state to LocaleSettings and Intl
    final lang = settingsState.settings?.language;
    useEffect(() {
      if (lang != null) {
        if (lang == 'system') {
          LocaleSettings.useDeviceLocale().then((locale) {
            Intl.defaultLocale = locale.languageCode;
          });
        } else {
          LocaleSettings.setLocaleRaw(lang).then((locale) {
            Intl.defaultLocale = locale.languageCode;
          });
        }
      }
      Intl.defaultLocale = LocaleSettings.currentLocale.languageCode;
      return null;
    }, [lang]);

    useEffect(() {
      // Run debt alerts check on startup
      ref.read(debtAlertServiceProvider).checkAlerts();

      // Check periodic backup reminder
      ref.read(backupReminderServiceProvider).checkAndNotify();

      // Clean up stale temporary exports
      ref.read(excelExportServiceProvider).cleanupOldExports();

      // Initialize quick actions
      QuickActionsService.instance.initialize();

      return null;
    }, const []);

    return TranslationProvider(
      child: MaterialApp.router(
        title: t.app.name,
        debugShowCheckedModeBanner: false,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: const [
          ...FLocalizations.localizationsDelegates,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        themeMode: themeMode,
        theme: lightTheme.toApproximateMaterialTheme(),
        darkTheme: darkTheme.toApproximateMaterialTheme(),
        builder: (context, child) => FTheme(
          data: Theme.brightnessOf(context) == Brightness.light ? lightTheme : darkTheme,
          child: Builder(
            builder: (context) {
              return MediaQuery.withClampedTextScaling(
                minScaleFactor: 0.8,
                maxScaleFactor: 1.1,
                child: ColoredBox(
                  color: context.theme.colors.background,
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: context.theme.breakpoints.sm),
                      child: FToaster(child: FTooltipGroup(child: child!)),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        routerConfig: router,
      ),
    );
  }
}
