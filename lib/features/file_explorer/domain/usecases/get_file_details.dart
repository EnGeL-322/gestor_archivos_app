import '../entities/file_item.dart';
import '../repositories/file_repository.dart';

class GetFileDetails {
  const GetFileDetails(this.repository);

  final FileRepository repository;

  Future<FileItem> call(String path) => repository.getFileDetails(path);
}
