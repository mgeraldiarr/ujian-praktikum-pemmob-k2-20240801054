import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../l10n/app_localizations.dart';
import '../main.dart';
import '../models/lost_item.dart';
import '../widgets/common.dart';

/// Halaman 2: Daftar barang (ListView + Card ber-border, NIM Genap).
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onReport});

  final VoidCallback onReport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = AppScope.of(context);

    Widget body;
    if (controller.isLoading && controller.items.isEmpty) {
      body = const Center(child: CircularProgressIndicator());
    } else if (controller.error != null && controller.items.isEmpty) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off, size: 48),
              const SizedBox(height: 8),
              Text(l10n.loadFailed(controller.error!),
                  textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(onPressed: controller.init, child: Text(l10n.retry)),
            ],
          ),
        ),
      );
    } else if (controller.items.isEmpty) {
      body = Center(child: Text(l10n.noItems));
    } else {
      body = RefreshIndicator(
        onRefresh: controller.init,
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 88),
          itemCount: controller.items.length,
          itemBuilder: (context, i) => _ItemCard(item: controller.items[i]),
        ),
      );
    }

    return Scaffold(
      appBar: NimAppBar(title: l10n.appTitle),
      body: Column(
        children: [
          if (controller.isLoading) const LinearProgressIndicator(),
          Expanded(child: body),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('reportItemFab'),
        onPressed: onReport,
        icon: const Icon(Icons.add),
        label: Text(l10n.reportItem),
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({required this.item});

  final LostItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = item.isFound ? Colors.green : Colors.red;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () =>
            Navigator.pushNamed(context, AppRoutes.detail, arguments: item.id),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.15),
                child: Icon(
                  item.isFound ? Icons.check_circle : Icons.search,
                  color: color,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    StatusChip(isFound: item.isFound),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () =>
                    deleteWithFeedback(context, item.id, item.itemName),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
