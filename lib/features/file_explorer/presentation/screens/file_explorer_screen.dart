import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/custom_dialog.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../favorites/presentation/providers/favorites_provider.dart';
import '../providers/file_explorer_provider.dart';
import '../widgets/breadcrumb_bar.dart';
import '../widgets/file_action_bottom_sheet.dart';
import '../widgets/file_details_dialog.dart';
import '../widgets/file_grid_item.dart';
import '../widgets/file_list_item.dart';

class FileExplorerScreen extends StatefulWidget {
  const FileExplorerScreen({super.key, this.initialPath});

  final String? initialPath;

  @override
  State<FileExplorerScreen> createState() => _FileExplorerScreenState();
}

class _FileExplorerScreenState extends State<FileExplorerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FileExplorerProvider>().loadPath(widget.initialPath);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FileExplorerProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(provider.selectedPaths.isEmpty ? 'Explorador' : '${provider.selectedPaths.length} seleccionados'),
            leading: provider.selectedPaths.isEmpty
                ? BackButton(onPressed: provider.goBack)
                : IconButton(onPressed: provider.clearSelection, icon: const Icon(Icons.close)),
            actions: [
              IconButton(onPressed: provider.toggleGridView, icon: Icon(provider.gridView ? Icons.view_list : Icons.grid_view)),
              PopupMenuButton<FileSortMode>(
                onSelected: provider.setSortMode,
                itemBuilder: (_) => const [
                  PopupMenuItem(value: FileSortMode.name, child: Text('Ordenar por nombre')),
                  PopupMenuItem(value: FileSortMode.size, child: Text('Ordenar por tamano')),
                  PopupMenuItem(value: FileSortMode.date, child: Text('Ordenar por fecha')),
                  PopupMenuItem(value: FileSortMode.type, child: Text('Ordenar por tipo')),
                ],
              ),
            ],
          ),
          body: Column(
            children: [
              BreadcrumbBar(path: provider.currentPath, onPathSelected: provider.loadPath),
              Expanded(child: _buildBody(provider)),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _createFolder(context, provider),
            child: const Icon(Icons.create_new_folder),
          ),
        );
      },
    );
  }

  Widget _buildBody(FileExplorerProvider provider) {
    if (provider.isLoading) return const LoadingWidget();
    if (provider.errorMessage != null) {
      return EmptyStateWidget(icon: Icons.error_outline, title: 'No se pudo abrir', message: provider.errorMessage!);
    }
    if (provider.files.isEmpty) {
      return const EmptyStateWidget(icon: Icons.folder_open, title: 'Carpeta vacia', message: 'No hay archivos para mostrar.');
    }
    if (provider.gridView) {
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.files.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.82,
        ),
        itemBuilder: (context, index) {
          final item = provider.files[index];
          return FileGridItem(
            item: item,
            selected: provider.selectedPaths.contains(item.path),
            onTap: () => provider.selectedPaths.isEmpty ? provider.open(item) : provider.toggleSelection(item),
            onLongPress: () => provider.toggleSelection(item),
          );
        },
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: provider.files.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = provider.files[index];
        return FileListItem(
          item: item,
          selected: provider.selectedPaths.contains(item.path),
          onTap: () => provider.selectedPaths.isEmpty ? provider.open(item) : provider.toggleSelection(item),
          onLongPress: () => provider.toggleSelection(item),
          onMore: () => _showActions(context, provider, item),
        );
      },
    );
  }

  Future<void> _createFolder(BuildContext context, FileExplorerProvider provider) async {
    final name = await CustomDialog.prompt(context, title: 'Nueva carpeta');
    if (name == null || name.isEmpty) return;
    final result = await provider.createFolder(name);
    if (!context.mounted || result.isSuccess) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result.message!)));
  }

  void _showActions(BuildContext context, FileExplorerProvider provider, item) {
    showModalBottomSheet(
      context: context,
      builder: (_) => FileActionBottomSheet(
        onOpen: () => provider.open(item),
        onRename: () async {
          final name = await CustomDialog.prompt(context, title: 'Renombrar', initialValue: item.name);
          if (name != null && name.isNotEmpty) await provider.rename(item, name);
        },
        onDelete: () async {
          final ok = await CustomDialog.confirm(context, title: 'Eliminar', message: 'Eliminar ${item.name}?');
          if (ok) await provider.delete(item);
        },
        onDetails: () async {
          final details = await provider.details(item);
          if (context.mounted && details != null) {
            showDialog(context: context, builder: (_) => FileDetailsDialog(item: details));
          }
        },
        onFavorite: () => context.read<FavoritesProvider>().toggle(item.path),
      ),
    );
  }
}
