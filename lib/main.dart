import 'package:flutter/material.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/l10n/app_localizations.dart';
import 'package:soldier_assistant_application/routing/router_config.dart';
import 'package:soldier_assistant_application/ui/core/themes/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Sarbaz name',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        PersianMaterialLocalizations.delegate,
        PersianCupertinoLocalizations.delegate,
        ...AppLocalizations.localizationsDelegates,
      ],
      supportedLocales: const [Locale('fa', 'IR')],
      locale: Locale('fa', 'IR'),
      darkTheme: AppTheme.dark(),
      themeMode: .dark,
      routerConfig: routerConfig,
    );
  }
}
