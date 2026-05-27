import 'package:flutter/material.dart';

import '../../../../core/utils/size_utils.dart';
import '../../../file_explorer/domain/entities/file_item.dart';
import '../../../file_explorer/presentation/widgets/file_icon.dart';

class SearchResultItem extends StatelessWidget {
  const SearchResultItem({super.key, required this.item, required this.onTap});

  final FileItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: FileIcon(type: item.type),
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text('${item.path}\n${SizeUtils.formatBytes(item.size)}'),
        isThreeLine: true,
      ),
    );
  }
}
