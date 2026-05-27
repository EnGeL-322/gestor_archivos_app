import '../entities/file_item.dart';
import '../repositories/file_repository.dart';

class GetFiles {
  const GetFiles(this.repository);

  final FileRepository repository;

  Future<List<FileItem>> call(String path) => repository.getFiles(path);
}
