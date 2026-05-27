import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../../shared/widgets/search_input.dart';
import '../../../file_explorer/domain/entities/file_item.dart';
import '../../../file_explorer/presentation/providers/file_explorer_provider.dart';
import '../providers/search_provider.dart';
import '../widgets/file_type_filter_chip.dart';
import '../widgets/search_result_item.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final root = Platform.isAndroid ? '/storage/emulated/0' : Directory.current.path;
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: Consumer<SearchProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SearchInput(
                  hint: 'Buscar por nombre',
                  onChanged: (_) {},
                  onSubmitted: (value) => provider.search(root, value),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final type in [null, FileType.image, FileType.video, FileType.audio, FileType.document, FileType.apk, FileType.compressed])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FileTypeFilterChip(
                          type: type,
                          selected: provider.filter == type,
                          onSelected: provider.setFilter,
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: provider.isLoading
                    ? const LoadingWidget()
                    : provider.results.isEmpty
                        ? const EmptyStateWidget(icon: Icons.search, title: 'Sin resultados', message: 'Escribe un nombre y presiona buscar.')
                        : ListView.separated(
                            padding: const EdgeInsets.all(12),
                            itemCount: provider.results.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final item = provider.results[index];
                              return SearchResultItem(
                                item: item,
                                onTap: () => context.read<FileExplorerProvider>().open(item),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}
