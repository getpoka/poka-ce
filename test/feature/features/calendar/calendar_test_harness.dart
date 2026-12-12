import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalCupertinoLocalizations, GlobalMaterialLocalizations;
import 'package:forui/forui.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/app/providers/repository_providers.dart';
import 'package:poka_ce/features/dashboard/presentation/controllers/balance_visibility_provider.dart';
import 'package:poka_ce/features/settings/presentation/controllers/settings_notifier.dart';
import 'package:poka_ce/i18n/strings.g.dart';
import 'package:poka_ce/theme/theme.dart';

/// Wraps [child] with the providers, localizations, theme and a minimal router used by calendar tests.
///
/// Detail routes render a plain label so navigation can be asserted without building real pages.
Widget calendarTestApp(Widget child, {List<Override> overrides = const [], bool isVisible = true}) {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(body: child),
      ),
      GoRoute(
        path: '/calendar',
        builder: (context, state) => Text('calendar:${state.uri.queryParameters['date'] ?? ''}'),
      ),
      GoRoute(path: '/recurring/:id', builder: (context, state) => Text('recurring:${state.pathParameters['id']}')),
      GoRoute(path: '/debts/:id', builder: (context, state) => Text('debt:${state.pathParameters['id']}')),
    ],
  );

  return ProviderScope(
    overrides: [
      balanceVisibilityProvider.overrideWithValue(isVisible),
      settingsProvider.overrideWithValue(const SettingsState(isLoading: false)),
      categoriesStreamProvider.overrideWith((ref) => Stream.value(const [])),
      accountsStreamProvider.overrideWith((ref) => Stream.value(const [])),
      ...overrides,
    ],
    child: TranslationProvider(
      child: MaterialApp.router(
        routerConfig: router,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: const [
          ...FLocalizations.localizationsDelegates,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        builder: (context, child) => FTheme(
          data: lightTheme,
          child: FToaster(child: child!),
        ),
      ),
    ),
  );
}
