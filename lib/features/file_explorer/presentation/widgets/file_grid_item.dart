import 'package:flutter/material.dart';

import '../../domain/entities/file_item.dart';
import 'file_icon.dart';

class FileGridItem extends StatelessWidget {
  const FileGridItem({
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
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FileIcon(type: item.type, size: 42),
              const SizedBox(height: 10),
              Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
