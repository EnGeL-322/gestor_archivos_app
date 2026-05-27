import '../repositories/file_repository.dart';

class CreateFolder {
  const CreateFolder(this.repository);

  final FileRepository repository;

  Future<void> call(String parentPath, String folderName) {
    return repository.createFolder(parentPath, folderName);
  }
}
