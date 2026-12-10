import 'package:flutter/material.dart';

import '../app_controller.dart';
import '../constants.dart';
import '../l10n/app_localizations.dart';

/// AppBar standar: judul '[Judul] (#054)' + switch Light/Dark Mode.
class NimAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NimAppBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final l10n = AppLocalizations.of(context);
    return AppBar(
      // Judul panjang (bahasa ID) diperkecil agar '(#054)' selalu terlihat.
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Text(AppConstants.appBarTitle(title)),
      ),
      actions: [
        Tooltip(
          message: l10n.darkMode,
          child: Row(
            children: [
              Icon(controller.isDark ? Icons.dark_mode : Icons.light_mode),
              Switch(
                key: const Key('darkModeSwitch'),
                value: controller.isDark,
                onChanged: (_) => controller.toggleTheme(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Badge status Hilang / Ditemukan.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.isFound});

  final bool isFound;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = isFound ? Colors.green : Colors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(
        isFound ? l10n.found : l10n.lost,
        style: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
    );
  }
}

void showSnack(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: error ? Colors.red.shade700 : null,
    ));
}

Future<bool> confirmDelete(BuildContext context, String name) async {
  final l10n = AppLocalizations.of(context);
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.delete),
      content: Text(l10n.deleteConfirm(name)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(l10n.delete),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Jalankan DELETE dengan SnackBar hasil. Mengembalikan true jika berhasil.
Future<bool> deleteWithFeedback(
    BuildContext context, int id, String name) async {
  final l10n = AppLocalizations.of(context);
  final controller = AppScope.of(context);
  if (!await confirmDelete(context, name)) return false;
  if (!context.mounted) return false;

  // Indikator loading selama request DELETE.
  final navigator = Navigator.of(context, rootNavigator: true);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );
  try {
    await controller.deleteItem(id);
    navigator.pop();
    if (context.mounted) showSnack(context, l10n.deleteSuccess);
    return true;
  } catch (e) {
    navigator.pop();
    if (context.mounted) {
      showSnack(context, l10n.deleteFailed(e.toString()), error: true);
    }
    return false;
  }
}
