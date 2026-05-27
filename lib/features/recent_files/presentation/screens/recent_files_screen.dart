import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../file_explorer/presentation/providers/file_explorer_provider.dart';
import '../../../file_explorer/presentation/widgets/file_list_item.dart';
import '../providers/recent_files_provider.dart';

class RecentFilesScreen extends StatefulWidget {
  const RecentFilesScreen({super.key});

  @override
  State<RecentFilesScreen> createState() => _RecentFilesScreenState();
}

class _RecentFilesScreenState extends State<RecentFilesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final root = Platform.isAndroid ? '/storage/emulated/0' : Directory.current.path;
      context.read<RecentFilesProvider>().load(root);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recientes')),
      body: Consumer<RecentFilesProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) return const LoadingWidget();
          if (provider.files.isEmpty) {
            return const EmptyStateWidget(icon: Icons.history, title: 'Sin recientes', message: 'No se encontraron archivos modificados recientemente.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: provider.files.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = provider.files[index];
              return FileListItem(
                item: item,
                selected: false,
                onTap: () => context.read<FileExplorerProvider>().open(item),
                onLongPress: () {},
                onMore: () {},
              );
            },
          );
        },
      ),
    );
  }
}
