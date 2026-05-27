import 'package:flutter/material.dart';

import '../../../file_explorer/domain/entities/file_item.dart';

class FileTypeFilterChip extends StatelessWidget {
  const FileTypeFilterChip({super.key, required this.type, required this.selected, required this.onSelected});

  final FileType? type;
  final bool selected;
  final ValueChanged<FileType?> onSelected;

  @override
  Widget build(BuildContext context) {
    final label = type == null ? 'Todo' : type!.name;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(type),
    );
  }
}
