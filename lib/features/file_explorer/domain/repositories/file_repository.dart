import '../entities/file_item.dart';

abstract class FileRepository {
  Future<List<FileItem>> getFiles(String path);
  Future<void> openFile(String path);
  Future<void> createFolder(String parentPath, String folderName);
  Future<void> renameFile(String path, String newName);
  Future<void> deleteFile(String path);
  Future<void> copyFile(String sourcePath, String destinationPath);
  Future<void> moveFile(String sourcePath, String destinationPath);
  Future<FileItem> getFileDetails(String path);
  Future<List<FileItem>> searchFiles(String rootPath, String query);
  Future<List<FileItem>> getRecentFiles(String rootPath);
}
