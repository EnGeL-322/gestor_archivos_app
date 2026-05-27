import '../../../file_explorer/domain/entities/file_item.dart';
import '../../../file_explorer/domain/repositories/file_repository.dart';
import '../entities/storage_category.dart';

class AnalyzeStorage {
  const AnalyzeStorage(this.repository);

  final FileRepository repository;

  Future<List<StorageCategory>> call(String rootPath) async {
    final files = await repository.searchFiles(rootPath, '.');
    final map = <FileType, ({int count, int total})>{};
    for (final file in files.where((item) => !item.isDirectory)) {
      final current = map[file.type] ?? (count: 0, total: 0);
      map[file.type] = (count: current.count + 1, total: current.total + file.size);
    }
    return map.entries
        .map((entry) => StorageCategory(type: entry.key, count: entry.value.count, totalSize: entry.value.total))
        .toList();
  }
}
