import '../../../file_explorer/domain/entities/file_item.dart';
import '../../../file_explorer/domain/repositories/file_repository.dart';

class GetRecentFiles {
  const GetRecentFiles(this.repository);

  final FileRepository repository;

  Future<List<FileItem>> call(String rootPath) => repository.getRecentFiles(rootPath);
}
