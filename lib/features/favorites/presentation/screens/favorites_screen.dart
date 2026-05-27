import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../providers/favorites_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: Consumer<FavoritesProvider>(
        builder: (context, provider, _) {
          if (provider.paths.isEmpty) {
            return const EmptyStateWidget(icon: Icons.star_border, title: 'Sin favoritos', message: 'Marca archivos o carpetas desde el explorador.');
          }
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: provider.paths.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final path = provider.paths[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.star),
                  title: Text(path.split('/').last),
                  subtitle: Text(path),
                  onTap: () => context.push('/explorer?path=${Uri.encodeComponent(path)}'),
                  trailing: IconButton(
                    onPressed: () => provider.toggle(path),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
