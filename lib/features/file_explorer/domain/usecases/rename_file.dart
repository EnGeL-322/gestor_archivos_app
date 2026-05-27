import '../repositories/file_repository.dart';

class RenameFile {
  const RenameFile(this.repository);

  final FileRepository repository;

  Future<void> call(String path, String newName) => repository.renameFile(path, newName);
}
