import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'home_page.dart';
import 'report_page.dart';
import 'summary_page.dart';

/// Navigasi utama NIM Genap: BottomNavigationBar.
class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: [
          HomePage(onReport: () => _goTo(1)),
          ReportPage(onSubmitted: () => _goTo(0)),
          const SummaryPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _goTo,
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.list_alt), label: l10n.home),
          BottomNavigationBarItem(
              icon: const Icon(Icons.add_circle_outline),
              label: l10n.reportItem),
          BottomNavigationBarItem(
              icon: const Icon(Icons.bar_chart), label: l10n.summary),
        ],
      ),
    );
  }
}
