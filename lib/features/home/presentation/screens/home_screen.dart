import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/category_card.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/storage_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String get rootPath => Platform.isAndroid ? '/storage/emulated/0' : Directory.current.path;

  @override
  Widget build(BuildContext context) {
    final categories = [
      (Icons.download, 'Descargas', '/explorer?path=${Uri.encodeComponent('$rootPath/Download')}'),
      (Icons.image, 'Imagenes', '/search'),
      (Icons.movie, 'Videos', '/search'),
      (Icons.audiotrack, 'Musica', '/search'),
      (Icons.description, 'Documentos', '/search'),
      (Icons.android, 'APK', '/search'),
      (Icons.archive, 'ZIP/RAR', '/search'),
      (Icons.history, 'Recientes', '/recent'),
      (Icons.star, 'Favoritos', '/favorites'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('SAC File Manager'),
        actions: [
          IconButton(onPressed: () => context.push('/search'), icon: const Icon(Icons.search)),
          IconButton(onPressed: () => context.push('/settings'), icon: const Icon(Icons.settings)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StorageCard(
            title: 'Almacenamiento interno',
            subtitle: rootPath,
            progress: 0.62,
            onTap: () => context.push('/explorer?path=${Uri.encodeComponent(rootPath)}'),
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              for (final category in categories)
                CategoryCard(
                  icon: category.$1,
                  label: category.$2,
                  onTap: () => context.push(category.$3),
                ),
            ],
          ),
          const SizedBox(height: 16),
          QuickActionCard(
            icon: Icons.pie_chart,
            title: 'Analisis de almacenamiento',
            subtitle: 'Resumen por tipo de archivo',
            onTap: () => context.push('/storage-analysis'),
          ),
        ],
      ),
    );
  }
}
