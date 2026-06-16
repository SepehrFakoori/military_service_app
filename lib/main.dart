import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/data/model/user_model_adapter.dart';
import 'package:soldier_assistant_application/l10n/app_localizations.dart';
import 'package:soldier_assistant_application/routing/router_config.dart';
import 'package:soldier_assistant_application/ui/core/themes/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Hive.initFlutter();
  Hive.registerAdapter(UserModelAdapter());
  runApp(ProviderScope(child: const MyApp()));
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
