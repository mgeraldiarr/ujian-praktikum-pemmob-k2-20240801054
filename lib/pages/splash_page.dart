import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';

/// Halaman 1: Splash / Onboarding.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple, scheme.surface],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    onPressed: () => controller.setLocale(Locale(
                        controller.locale.languageCode == 'en' ? 'id' : 'en')),
                    icon: const Icon(Icons.translate),
                    label: Text(controller.locale.languageCode.toUpperCase()),
                  ),
                ),
                const Spacer(),
                const CircleAvatar(
                  radius: 56,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.travel_explore,
                      size: 64, color: Colors.deepPurple),
                ),
                const SizedBox(height: 24),
                Text(
                  AppConstants.appBarTitle(l10n.appTitle),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.splashSubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 32),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(AppConstants.studentName,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${l10n.studentId}: ${AppConstants.studentNim}'),
                        Text(
                            '${l10n.package}: ${AppConstants.packageName} • ${l10n.even}'),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    key: const Key('enterButton'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () => Navigator.pushReplacementNamed(
                        context, AppRoutes.main),
                    icon: const Icon(Icons.login),
                    label: Text(l10n.enterService),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
