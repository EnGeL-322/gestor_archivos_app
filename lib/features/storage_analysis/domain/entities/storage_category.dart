import '../../../file_explorer/domain/entities/file_item.dart';

class StorageCategory {
  const StorageCategory({
    required this.type,
    required this.count,
    required this.totalSize,
  });

  final FileType type;
  final int count;
  final int totalSize;
}
