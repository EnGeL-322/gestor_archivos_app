import '../repositories/file_repository.dart';

class DeleteFile {
  const DeleteFile(this.repository);

  final FileRepository repository;

  Future<void> call(String path) => repository.deleteFile(path);
}
