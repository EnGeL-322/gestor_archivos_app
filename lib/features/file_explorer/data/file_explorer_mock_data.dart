import 'package:flutter/material.dart';

import '../domain/file_category.dart';
import '../domain/file_item.dart';
import '../domain/storage_volume.dart';

class FileExplorerMockData {
  const FileExplorerMockData._();

  static const volumes = [
    StorageVolume(
      name: 'Almacenamiento interno',
      usedLabel: '74.3 GB usados',
      totalLabel: '128 GB',
      progress: 0.58,
    ),
    StorageVolume(
      name: 'Tarjeta SD',
      usedLabel: '18.1 GB usados',
      totalLabel: '64 GB',
      progress: 0.28,
    ),
  ];

  static const categories = [
    FileCategory(
      name: 'Imagenes',
      countLabel: '2,418',
      icon: Icons.image,
      color: Color(0xFF43A047),
    ),
    FileCategory(
      name: 'Videos',
      countLabel: '184',
      icon: Icons.movie,
      color: Color(0xFFE53935),
    ),
    FileCategory(
      name: 'Musica',
      countLabel: '932',
      icon: Icons.audiotrack,
      color: Color(0xFF8E24AA),
    ),
    FileCategory(
      name: 'Docs',
      countLabel: '327',
      icon: Icons.description,
      color: Color(0xFF1E88E5),
    ),
    FileCategory(
      name: 'Apps',
      countLabel: '71',
      icon: Icons.android,
      color: Color(0xFF00897B),
    ),
    FileCategory(
      name: 'ZIP',
      countLabel: '46',
      icon: Icons.archive,
      color: Color(0xFF6D4C41),
    ),
  ];

  static const recentFiles = [
    FileItem(
      name: 'Download',
      type: FileItemType.folder,
      sizeLabel: '42 elementos',
      modifiedLabel: 'Hoy 10:42',
      path: '/storage/emulated/0/Download',
      items: 42,
    ),
    FileItem(
      name: 'DCIM',
      type: FileItemType.folder,
      sizeLabel: '1,204 elementos',
      modifiedLabel: 'Ayer',
      path: '/storage/emulated/0/DCIM',
      items: 1204,
    ),
    FileItem(
      name: 'proyecto_rfilexplorer.apk',
      type: FileItemType.app,
      sizeLabel: '44.9 MB',
      modifiedLabel: 'Hace 5 min',
      path: '/storage/emulated/0/Download/proyecto_rfilexplorer.apk',
    ),
    FileItem(
      name: 'captura_inicio.png',
      type: FileItemType.image,
      sizeLabel: '2.4 MB',
      modifiedLabel: 'Hoy',
      path: '/storage/emulated/0/Pictures/captura_inicio.png',
    ),
    FileItem(
      name: 'respaldo_documentos.zip',
      type: FileItemType.archive,
      sizeLabel: '812 MB',
      modifiedLabel: 'Lunes',
      path: '/storage/emulated/0/Backups/respaldo_documentos.zip',
    ),
    FileItem(
      name: 'facturas_mayo.pdf',
      type: FileItemType.document,
      sizeLabel: '780 KB',
      modifiedLabel: '18 may',
      path: '/storage/emulated/0/Documents/facturas_mayo.pdf',
    ),
  ];
}
