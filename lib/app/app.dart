import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/storage/preferences_provider.dart';
import '../l10n/app_localizations.dart';
import 'router/app_router.dart';
import 'theme/nafees_theme.dart';

class NafeesApp extends ConsumerWidget {
  const NafeesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'NAFEES',
      debugShowCheckedModeBanner: false,
      theme: NafeesTheme.light(),
      darkTheme: NafeesTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: LocaleNotifier.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
