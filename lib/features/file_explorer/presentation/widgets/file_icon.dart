import 'package:flutter/material.dart';

import '../../domain/entities/file_item.dart';

class FileIcon extends StatelessWidget {
  const FileIcon({super.key, required this.type, this.size = 32});

  final FileType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (type) {
      FileType.folder => (Icons.folder, Colors.amber),
      FileType.image => (Icons.image, Colors.green),
      FileType.video => (Icons.movie, Colors.red),
      FileType.audio => (Icons.audiotrack, Colors.purple),
      FileType.document => (Icons.description, Colors.blue),
      FileType.apk => (Icons.android, Colors.teal),
      FileType.compressed => (Icons.archive, Colors.brown),
      FileType.unknown => (Icons.insert_drive_file, Colors.grey),
    };
    return Icon(icon, color: color, size: size);
  }
}
