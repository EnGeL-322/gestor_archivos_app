import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/empty_state_widget.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../providers/storage_analysis_provider.dart';
import '../widgets/storage_category_item.dart';
import '../widgets/storage_chart_card.dart';

class StorageAnalysisScreen extends StatefulWidget {
  const StorageAnalysisScreen({super.key});

  @override
  State<StorageAnalysisScreen> createState() => _StorageAnalysisScreenState();
}

class _StorageAnalysisScreenState extends State<StorageAnalysisScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final root = Platform.isAndroid ? '/storage/emulated/0' : Directory.current.path;
      context.read<StorageAnalysisProvider>().load(root);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analisis')),
      body: Consumer<StorageAnalysisProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) return const LoadingWidget();
          if (provider.categories.isEmpty) {
            return const EmptyStateWidget(icon: Icons.pie_chart_outline, title: 'Sin datos', message: 'No se pudo analizar el almacenamiento.');
          }
          final total = provider.categories.fold<int>(0, (sum, item) => sum + item.count);
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: provider.categories.length + 1,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              if (index == 0) return StorageChartCard(total: total);
              return StorageCategoryItem(category: provider.categories[index - 1]);
            },
          );
        },
      ),
    );
  }
}
