import 'package:flutter/material.dart';

import '../../features/file_explorer/presentation/pages/file_explorer_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  ExplorerTab _selectedTab = ExplorerTab.home;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FileExplorerPage(selectedTab: _selectedTab),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: ExplorerTab.values.indexOf(_selectedTab),
        onDestinationSelected: (value) {
          setState(() => _selectedTab = ExplorerTab.values[value]);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Local',
          ),
          NavigationDestination(
            icon: Icon(Icons.wifi_tethering_outlined),
            selectedIcon: Icon(Icons.wifi_tethering),
            label: 'Red',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_outlined),
            selectedIcon: Icon(Icons.apps),
            label: 'Tools',
          ),
        ],
      ),
    );
  }
}
