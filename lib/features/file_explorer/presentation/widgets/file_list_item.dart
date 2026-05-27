import 'package:flutter/material.dart';

import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/size_utils.dart';
import '../../domain/entities/file_item.dart';
import 'file_icon.dart';

class FileListItem extends StatelessWidget {
  const FileListItem({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
    required this.onLongPress,
    required this.onMore,
  });

  final FileItem item;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
      child: ListTile(
        onTap: onTap,
        onLongPress: onLongPress,
        leading: FileIcon(type: item.type),
        title: Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          item.isDirectory ? SacDateUtils.formatDate(item.modifiedDate) : '${SizeUtils.formatBytes(item.size)} - ${SacDateUtils.formatDate(item.modifiedDate)}',
        ),
        trailing: IconButton(onPressed: onMore, icon: const Icon(Icons.more_vert)),
      ),
    );
  }
}
