import 'package:flutter/material.dart';

import '../../data/file_explorer_mock_data.dart';
import '../../domain/file_item.dart';
import '../widgets/action_toolbar.dart';
import '../widgets/category_grid.dart';
import '../widgets/file_list_tile.dart';
import '../widgets/storage_card.dart';

enum ExplorerTab { home, local, network, tools }

class FileExplorerPage extends StatefulWidget {
  const FileExplorerPage({super.key, required this.selectedTab});

  final ExplorerTab selectedTab;

  @override
  State<FileExplorerPage> createState() => _FileExplorerPageState();
}

class _FileExplorerPageState extends State<FileExplorerPage> {
  final Set<String> _selectedPaths = {};
  bool _gridMode = false;

  @override
  void didUpdateWidget(covariant FileExplorerPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedTab != widget.selectedTab) {
      _selectedPaths.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedCount = _selectedPaths.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCount == 0 ? 'R File Explorer' : '$selectedCount seleccionado'),
        leading: selectedCount == 0
            ? const Icon(Icons.folder_copy)
            : IconButton(
                onPressed: () => setState(_selectedPaths.clear),
                icon: const Icon(Icons.close),
                tooltip: 'Cancelar seleccion',
              ),
        actions: [
          IconButton(
            onPressed: () => setState(() => _gridMode = !_gridMode),
            icon: Icon(_gridMode ? Icons.view_list : Icons.grid_view),
            tooltip: _gridMode ? 'Ver lista' : 'Ver cuadricula',
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: 'Buscar',
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'new_folder', child: Text('Nueva carpeta')),
              PopupMenuItem(value: 'sort', child: Text('Ordenar por')),
              PopupMenuItem(value: 'settings', child: Text('Configuracion')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _buildCurrentTab()),
          if (selectedCount > 0) ActionToolbar(selectedCount: selectedCount),
        ],
      ),
      floatingActionButton: selectedCount == 0
          ? FloatingActionButton(
              onPressed: () {},
              tooltip: 'Accion rapida',
              child: const Icon(Icons.add),
            )
          : null,
    );
  }

  Widget _buildCurrentTab() {
    return switch (widget.selectedTab) {
      ExplorerTab.home => _HomeExplorerView(
          gridMode: _gridMode,
          selectedPaths: _selectedPaths,
          onToggleSelection: _toggleSelection,
        ),
      ExplorerTab.local => _LocalExplorerView(
          gridMode: _gridMode,
          selectedPaths: _selectedPaths,
          onToggleSelection: _toggleSelection,
        ),
      ExplorerTab.network => const _PlaceholderExplorerView(
          icon: Icons.wifi_tethering,
          title: 'Administrador de red',
          message: 'FTP, SMB, nube y transferencia Wi-Fi quedan listos como modulo.',
        ),
      ExplorerTab.tools => const _ToolsExplorerView(),
    };
  }

  void _toggleSelection(FileItem item) {
    setState(() {
      if (_selectedPaths.contains(item.path)) {
        _selectedPaths.remove(item.path);
      } else {
        _selectedPaths.add(item.path);
      }
    });
  }
}

class _HomeExplorerView extends StatelessWidget {
  const _HomeExplorerView({
    required this.gridMode,
    required this.selectedPaths,
    required this.onToggleSelection,
  });

  final bool gridMode;
  final Set<String> selectedPaths;
  final ValueChanged<FileItem> onToggleSelection;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: 'Buscar archivos, apps o carpetas',
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (final volume in FileExplorerMockData.volumes) ...[
          StorageCard(volume: volume),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 10),
        const CategoryGrid(categories: FileExplorerMockData.categories),
        const SizedBox(height: 18),
        _SectionHeader(
          title: 'Recientes',
          actionLabel: gridMode ? 'Cuadricula' : 'Lista',
        ),
        const SizedBox(height: 8),
        _FileCollection(
          gridMode: gridMode,
          items: FileExplorerMockData.recentFiles,
          selectedPaths: selectedPaths,
          onToggleSelection: onToggleSelection,
        ),
      ],
    );
  }
}

class _LocalExplorerView extends StatelessWidget {
  const _LocalExplorerView({
    required this.gridMode,
    required this.selectedPaths,
    required this.onToggleSelection,
  });

  final bool gridMode;
  final Set<String> selectedPaths;
  final ValueChanged<FileItem> onToggleSelection;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const _PathBar(path: 'Inicio / Almacenamiento interno'),
        const SizedBox(height: 12),
        _FileCollection(
          gridMode: gridMode,
          items: FileExplorerMockData.recentFiles,
          selectedPaths: selectedPaths,
          onToggleSelection: onToggleSelection,
        ),
      ],
    );
  }
}

class _FileCollection extends StatelessWidget {
  const _FileCollection({
    required this.gridMode,
    required this.items,
    required this.selectedPaths,
    required this.onToggleSelection,
  });

  final bool gridMode;
  final List<FileItem> items;
  final Set<String> selectedPaths;
  final ValueChanged<FileItem> onToggleSelection;

  @override
  Widget build(BuildContext context) {
    if (!gridMode) {
      return Column(
        children: [
          for (final item in items) ...[
            FileListTile(
              item: item,
              selected: selectedPaths.contains(item.path),
              onLongPress: () => onToggleSelection(item),
              onTap: selectedPaths.isEmpty ? () {} : () => onToggleSelection(item),
            ),
            const SizedBox(height: 8),
          ],
        ],
      );
    }

    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        final selected = selectedPaths.contains(item.path);
        return InkWell(
          borderRadius: BorderRadius.circular(8),
          onLongPress: () => onToggleSelection(item),
          onTap: selectedPaths.isEmpty ? () {} : () => onToggleSelection(item),
          child: Card(
            color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.icon, color: item.color, size: 38),
                  const SizedBox(height: 10),
                  Text(
                    item.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ToolsExplorerView extends StatelessWidget {
  const _ToolsExplorerView();

  @override
  Widget build(BuildContext context) {
    const tools = [
      (Icons.cleaning_services, 'Limpiador', 'Archivos basura y cache'),
      (Icons.storage, 'Analizador', 'Uso por carpeta y tipo'),
      (Icons.lock, 'Caja fuerte', 'Archivos privados'),
      (Icons.cloud_upload, 'Nube', 'Respaldos y sincronizacion'),
      (Icons.phonelink, 'Remoto', 'Administrar desde navegador'),
      (Icons.archive, 'Compresor', 'ZIP, RAR y 7z'),
    ];

    return GridView.count(
      padding: const EdgeInsets.all(16),
      crossAxisCount: 2,
      childAspectRatio: 1.35,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      children: [
        for (final tool in tools)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(tool.$1, color: Theme.of(context).colorScheme.primary),
                  const Spacer(),
                  Text(
                    tool.$2,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  Text(tool.$3, maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _PlaceholderExplorerView extends StatelessWidget {
  const _PlaceholderExplorerView({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 58, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _PathBar extends StatelessWidget {
  const _PathBar({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.folder_open, size: 20),
            const SizedBox(width: 8),
            Expanded(child: Text(path, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.actionLabel});

  final String title;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
        Text(actionLabel, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }
}
