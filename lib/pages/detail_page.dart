import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../l10n/app_localizations.dart';
import '../widgets/common.dart';

/// Halaman 4: Detail barang + ubah status Hilang / Ditemukan.
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.itemId});

  final int itemId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = AppScope.of(context);
    final item = controller.findById(itemId);

    if (item == null) {
      return Scaffold(
        appBar: NimAppBar(title: l10n.itemDetail),
        body: Center(child: Text(l10n.noItems)),
      );
    }

    return Scaffold(
      appBar: NimAppBar(title: l10n.itemDetail),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(item.itemName,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold)),
                      ),
                      StatusChip(isFound: item.isFound),
                    ],
                  ),
                  const Divider(height: 24),
                  _row(context, Icons.tag, l10n.itemId, '${item.id}'),
                  _row(context, Icons.inventory_2_outlined, l10n.itemName,
                      item.itemName),
                  _row(context, Icons.notes, l10n.description,
                      item.description),
                  _row(context, Icons.flag_outlined, l10n.itemStatus,
                      item.isFound ? l10n.found : l10n.lost),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.location_on, color: Colors.red),
                    const SizedBox(width: 8),
                    Text(l10n.location,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 8),
                  Text('${l10n.latitude}: ${item.latitude.toStringAsFixed(6)}'),
                  Text(
                      '${l10n.longitude}: ${item.longitude.toStringAsFixed(6)}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            key: const Key('toggleStatusButton'),
            style: FilledButton.styleFrom(
              backgroundColor: item.isFound ? Colors.red : Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () async {
              await controller.toggleStatus(item.id);
              if (!context.mounted) return;
              final updated = controller.findById(item.id)!;
              showSnack(context,
                  l10n.statusChanged(updated.isFound ? l10n.found : l10n.lost));
            },
            icon: Icon(item.isFound ? Icons.search : Icons.check_circle),
            label: Text(item.isFound ? l10n.markAsLost : l10n.markAsFound),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () async {
              final ok =
                  await deleteWithFeedback(context, item.id, item.itemName);
              if (ok && context.mounted) Navigator.pop(context);
            },
            icon: const Icon(Icons.delete_outline),
            label: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.labelMedium),
                Text(value),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
