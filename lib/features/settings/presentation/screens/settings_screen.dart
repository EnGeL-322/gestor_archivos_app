import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/config/app_config.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Configuracion')),
          body: ListView(
            children: [
              SwitchListTile(
                title: const Text('Tema oscuro'),
                value: provider.themeMode == ThemeMode.dark,
                onChanged: provider.toggleTheme,
              ),
              SwitchListTile(
                title: const Text('Mostrar archivos ocultos'),
                value: provider.showHiddenFiles,
                onChanged: provider.toggleHiddenFiles,
              ),
              ListTile(
                title: const Text('Vista predeterminada'),
                subtitle: Text(provider.defaultViewMode.name),
                trailing: DropdownButton<ExplorerViewMode>(
                  value: provider.defaultViewMode,
                  onChanged: (value) {
                    if (value != null) provider.setViewMode(value);
                  },
                  items: ExplorerViewMode.values
                      .map((mode) => DropdownMenuItem(value: mode, child: Text(mode.name)))
                      .toList(),
                ),
              ),
              ListTile(
                title: const Text('Orden predeterminado'),
                subtitle: Text(provider.defaultSortMode.name),
                trailing: DropdownButton<ExplorerSortMode>(
                  value: provider.defaultSortMode,
                  onChanged: (value) {
                    if (value != null) provider.setSortMode(value);
                  },
                  items: ExplorerSortMode.values
                      .map((mode) => DropdownMenuItem(value: mode, child: Text(mode.name)))
                      .toList(),
                ),
              ),
              const AboutListTile(
                icon: Icon(Icons.info_outline),
                applicationName: AppConfig.appName,
                applicationVersion: AppConfig.appVersion,
                applicationLegalese: 'Offline, sin backend, sin publicidad y sin rastreadores.',
              ),
            ],
          ),
        );
      },
    );
  }
}
