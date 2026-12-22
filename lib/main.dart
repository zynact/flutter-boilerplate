import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';

import 'common/globals.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'providers/data_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  secureStorage = const FlutterSecureStorage();
  runApp(const ZynactTemplateApp());
}

class ZynactTemplateApp extends StatefulWidget {
  const ZynactTemplateApp({super.key});

  @override
  State<ZynactTemplateApp> createState() => _ZynactTemplateAppState();
}

class _ZynactTemplateAppState extends State<ZynactTemplateApp> {
  final _dataProvider = DataProvider();
  late final _router = AppRouter(_dataProvider).router;

  @override
  void dispose() {
    _router.dispose();
    _dataProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [ChangeNotifierProvider.value(value: _dataProvider)],
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: _router,
    ),
  );
}
