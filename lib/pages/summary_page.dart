import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../widgets/common.dart';

/// Halaman 5: Rekapitulasi Hilang vs Ditemukan, bahasa, dan profil.
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = AppScope.of(context);
    final total = controller.items.length;
    final foundRatio = total == 0 ? 0.0 : controller.foundCount / total;

    return Scaffold(
      appBar: NimAppBar(title: l10n.summaryAndSettings),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: l10n.lost,
                  value: controller.lostCount,
                  color: Colors.red,
                  icon: Icons.search,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: l10n.found,
                  value: controller.foundCount,
                  color: Colors.green,
                  icon: Icons.check_circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${l10n.totalItems}: $total',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: foundRatio,
                      minHeight: 12,
                      color: Colors.green,
                      backgroundColor: Colors.red.withValues(alpha: 0.3),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text('${l10n.found}: ${(foundRatio * 100).toStringAsFixed(0)}%'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(l10n.language, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'en', label: Text('English')),
              ButtonSegment(value: 'id', label: Text('Indonesia')),
            ],
            selected: {controller.locale.languageCode},
            onSelectionChanged: (s) => controller.setLocale(Locale(s.first)),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.dark_mode),
            title: Text(l10n.darkMode),
            value: controller.isDark,
            onChanged: (_) => controller.toggleTheme(),
          ),
          const SizedBox(height: 12),
          Text(l10n.studentProfile,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: const Text(AppConstants.studentName),
                  subtitle: Text('${l10n.studentId}: ${AppConstants.studentNim}'),
                ),
                const Divider(height: 1),
                _info(l10n.nimCategory, l10n.even),
                _info(l10n.className, AppConstants.studentClass),
                _info(l10n.package, AppConstants.packageName),
              ],
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: controller.isLoading
                ? null
                : () async {
                    await controller.reloadFromApi();
                    if (!context.mounted) return;
                    if (controller.error != null) {
                      showSnack(context, l10n.loadFailed(controller.error!),
                          error: true);
                    }
                  },
            icon: controller.isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.refresh),
            label: Text(l10n.refreshFromApi),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) => ListTile(
        dense: true,
        title: Text(label),
        trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      );
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String label;
  final int value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: color, width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text('$value',
                style: TextStyle(
                    fontSize: 28, fontWeight: FontWeight.bold, color: color)),
            Text(label),
          ],
        ),
      ),
    );
  }
}
