enum FileType { folder, image, video, audio, document, apk, compressed, unknown }

class FileItem {
  const FileItem({
    required this.id,
    required this.name,
    required this.path,
    required this.parentPath,
    required this.isDirectory,
    required this.size,
    required this.modifiedDate,
    required this.extension,
    required this.type,
    required this.isHidden,
    required this.canRead,
    required this.canWrite,
  });

  final String id;
  final String name;
  final String path;
  final String parentPath;
  final bool isDirectory;
  final int size;
  final DateTime modifiedDate;
  final String extension;
  final FileType type;
  final bool isHidden;
  final bool canRead;
  final bool canWrite;
}
