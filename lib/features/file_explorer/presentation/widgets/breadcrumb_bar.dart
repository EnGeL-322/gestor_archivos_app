import 'dart:io';

import 'package:flutter/material.dart';

class BreadcrumbBar extends StatelessWidget {
  const BreadcrumbBar({super.key, required this.path, required this.onPathSelected});

  final String path;
  final ValueChanged<String> onPathSelected;

  @override
  Widget build(BuildContext context) {
    final separator = Platform.pathSeparator;
    final parts = path.split(separator).where((part) => part.isNotEmpty).toList();
    final paths = <String>[];
    var current = Platform.isWindows ? '' : separator;
    for (final part in parts) {
      current = current.endsWith(separator) ? '$current$part' : '$current$separator$part';
      paths.add(current);
    }
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => ActionChip(
          label: Text(index == 0 ? parts[index] : parts[index]),
          onPressed: () => onPathSelected(paths[index]),
        ),
        separatorBuilder: (context, index) => const Icon(Icons.chevron_right, size: 18),
        itemCount: parts.length,
      ),
    );
  }
}
