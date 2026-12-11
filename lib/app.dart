import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/settings/theme_mode_provider.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';

class MiBalanceApp extends ConsumerWidget {
  const MiBalanceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Si el idioma del teléfono no está soportado, usamos español.
      localeResolutionCallback: (locale, supported) {
        for (final l in supported) {
          if (l.languageCode == locale?.languageCode) return l;
        }
        return const Locale('es');
      },
    );
  }
}
