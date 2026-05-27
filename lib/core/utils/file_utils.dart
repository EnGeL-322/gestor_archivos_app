import 'dart:io';

import '../constants/file_constants.dart';
import '../../features/file_explorer/domain/entities/file_item.dart';

class FileUtils {
  const FileUtils._();

  static String extensionOf(String path) {
    final name = path.split(Platform.pathSeparator).last;
    final dotIndex = name.lastIndexOf('.');
    if (dotIndex < 0 || dotIndex == name.length - 1) return '';
    return name.substring(dotIndex + 1).toLowerCase();
  }

  static FileType typeFromPath(String path, {required bool isDirectory}) {
    if (isDirectory) return FileType.folder;
    final extension = extensionOf(path);
    if (FileConstants.imageExtensions.contains(extension)) return FileType.image;
    if (FileConstants.videoExtensions.contains(extension)) return FileType.video;
    if (FileConstants.audioExtensions.contains(extension)) return FileType.audio;
    if (FileConstants.documentExtensions.contains(extension)) return FileType.document;
    if (FileConstants.apkExtensions.contains(extension)) return FileType.apk;
    if (FileConstants.compressedExtensions.contains(extension)) return FileType.compressed;
    return FileType.unknown;
  }

  static bool isHidden(String path) => path.split(Platform.pathSeparator).last.startsWith('.');
}
