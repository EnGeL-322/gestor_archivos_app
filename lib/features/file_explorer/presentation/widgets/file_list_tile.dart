import 'package:flutter/material.dart';

import '../../domain/file_item.dart';

class FileListTile extends StatelessWidget {
  const FileListTile({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
    required this.onLongPress,
  });

  final FileItem item;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
      child: ListTile(
        onTap: onTap,
        onLongPress: onLongPress,
        leading: Stack(
          alignment: Alignment.bottomRight,
          children: [
            Icon(item.icon, color: item.color, size: 34),
            if (selected)
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_circle,
                  size: 18,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
          ],
        ),
        title: Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('${item.sizeLabel} - ${item.modifiedLabel}'),
        trailing: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.more_vert),
          tooltip: 'Mas acciones',
        ),
      ),
    );
  }
}
