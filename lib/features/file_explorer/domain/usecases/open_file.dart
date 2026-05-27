import '../repositories/file_repository.dart';

class OpenFile {
  const OpenFile(this.repository);

  final FileRepository repository;

  Future<void> call(String path) => repository.openFile(path);
}
