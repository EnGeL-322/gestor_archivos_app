import '../repositories/file_repository.dart';

class MoveFile {
  const MoveFile(this.repository);

  final FileRepository repository;

  Future<void> call(String sourcePath, String destinationPath) {
    return repository.moveFile(sourcePath, destinationPath);
  }
}
