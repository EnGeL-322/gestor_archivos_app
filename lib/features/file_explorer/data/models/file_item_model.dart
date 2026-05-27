import '../../domain/entities/file_item.dart';

class FileItemModel extends FileItem {
  const FileItemModel({
    required super.id,
    required super.name,
    required super.path,
    required super.parentPath,
    required super.isDirectory,
    required super.size,
    required super.modifiedDate,
    required super.extension,
    required super.type,
    required super.isHidden,
    required super.canRead,
    required super.canWrite,
  });
}
