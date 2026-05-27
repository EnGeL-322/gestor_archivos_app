import '../../domain/entities/file_item.dart';
import '../../domain/repositories/file_repository.dart';
import '../datasources/local_file_datasource.dart';

class FileRepositoryImpl implements FileRepository {
  FileRepositoryImpl(this.datasource);

  final LocalFileDatasource datasource;

  @override
  Future<List<FileItem>> getFiles(String path) => datasource.getFiles(path);

  @override
  Future<void> openFile(String path) => datasource.openFile(path);

  @override
  Future<void> createFolder(String parentPath, String folderName) {
    return datasource.createFolder(parentPath, folderName);
  }

  @override
  Future<void> renameFile(String path, String newName) => datasource.renameFile(path, newName);

  @override
  Future<void> deleteFile(String path) => datasource.deleteFile(path);

  @override
  Future<void> copyFile(String sourcePath, String destinationPath) {
    return datasource.copyFile(sourcePath, destinationPath);
  }

  @override
  Future<void> moveFile(String sourcePath, String destinationPath) {
    return datasource.moveFile(sourcePath, destinationPath);
  }

  @override
  Future<FileItem> getFileDetails(String path) => datasource.getFileDetails(path);

  @override
  Future<List<FileItem>> searchFiles(String rootPath, String query) {
    return datasource.searchFiles(rootPath, query);
  }

  @override
  Future<List<FileItem>> getRecentFiles(String rootPath) => datasource.getRecentFiles(rootPath);
}
