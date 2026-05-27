import '../../../file_explorer/domain/entities/file_item.dart';
import '../../../file_explorer/domain/repositories/file_repository.dart';

class SearchFiles {
  const SearchFiles(this.repository);

  final FileRepository repository;

  Future<List<FileItem>> call(String rootPath, String query) {
    return repository.searchFiles(rootPath, query);
  }
}
