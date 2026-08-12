import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'router/app_router.dart';

/// Root application widget (RULE.md §3, §15).
class App extends StatelessWidget {
  final ThemeData lightTheme;
  final ThemeData darkTheme;

  const App({super.key, required this.lightTheme, required this.darkTheme});

  @override
  Widget build(BuildContext context) {
    final mode = AdaptiveTheme.of(context).mode;

    return MaterialApp.router(
      title: 'Nguyen Bac — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: switch (mode) {
        AdaptiveThemeMode.light => ThemeMode.light,
        AdaptiveThemeMode.dark => ThemeMode.dark,
        AdaptiveThemeMode.system => ThemeMode.system,
      },
      routerConfig: AppRouter.router,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
