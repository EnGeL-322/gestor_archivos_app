import 'package:flutter/material.dart';

import '../../../../core/utils/size_utils.dart';
import '../../domain/entities/storage_category.dart';

class StorageCategoryItem extends StatelessWidget {
  const StorageCategoryItem({super.key, required this.category});

  final StorageCategory category;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.insert_chart),
        title: Text(category.type.name),
        subtitle: Text('${category.count} archivos'),
        trailing: Text(SizeUtils.formatBytes(category.totalSize)),
      ),
    );
  }
}
