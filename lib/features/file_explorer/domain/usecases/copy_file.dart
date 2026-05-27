import '../repositories/file_repository.dart';

class CopyFile {
  const CopyFile(this.repository);

  final FileRepository repository;

  Future<void> call(String sourcePath, String destinationPath) {
    return repository.copyFile(sourcePath, destinationPath);
  }
}
