import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_controller.dart';
import 'l10n/app_localizations.dart';
import 'pages/detail_page.dart';
import 'pages/main_shell.dart';
import 'pages/splash_page.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';
import 'theme.dart';

void main() {
  final controller = AppController(
    api: ApiService(),
    storage: LocalJsonStorage(),
  );
  runApp(LostFoundApp(controller: controller));
  controller.init();
}

class AppRoutes {
  AppRoutes._();
  static const splash = '/';
  static const main = '/main';
  static const detail = '/detail';
}

class LostFoundApp extends StatelessWidget {
  const LostFoundApp({
    super.key,
    required this.controller,
    this.initialRoute = AppRoutes.splash,
  });

  final AppController controller;
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: controller.themeMode,
          locale: controller.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          initialRoute: initialRoute,
          routes: {
            AppRoutes.splash: (_) => const SplashPage(),
            AppRoutes.main: (_) => const MainShell(),
          },
          onGenerateRoute: (settings) {
            if (settings.name == AppRoutes.detail) {
              final id = settings.arguments as int;
              return MaterialPageRoute(
                settings: settings,
                builder: (_) => DetailPage(itemId: id),
              );
            }
            return null;
          },
        ),
      ),
    );
  }
}
