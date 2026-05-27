import 'package:flutter/material.dart';

enum FileItemType { folder, image, video, audio, document, archive, app }

class FileItem {
  const FileItem({
    required this.name,
    required this.type,
    required this.sizeLabel,
    required this.modifiedLabel,
    required this.path,
    this.items = 0,
  });

  final String name;
  final FileItemType type;
  final String sizeLabel;
  final String modifiedLabel;
  final String path;
  final int items;

  bool get isFolder => type == FileItemType.folder;

  IconData get icon {
    return switch (type) {
      FileItemType.folder => Icons.folder,
      FileItemType.image => Icons.image,
      FileItemType.video => Icons.movie,
      FileItemType.audio => Icons.audiotrack,
      FileItemType.document => Icons.description,
      FileItemType.archive => Icons.archive,
      FileItemType.app => Icons.android,
    };
  }

  Color get color {
    return switch (type) {
      FileItemType.folder => const Color(0xFFFFB300),
      FileItemType.image => const Color(0xFF43A047),
      FileItemType.video => const Color(0xFFE53935),
      FileItemType.audio => const Color(0xFF8E24AA),
      FileItemType.document => const Color(0xFF1E88E5),
      FileItemType.archive => const Color(0xFF6D4C41),
      FileItemType.app => const Color(0xFF00897B),
    };
  }
}
