import 'dart:io';

import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/file_utils.dart';
import '../models/file_item_model.dart';

class LocalFileDatasource {
  Future<String> getDefaultRootPath() async {
    if (Platform.isAndroid) {
      final root = Directory('/storage/emulated/0');
      if (await root.exists()) return root.path;
    }
    return (await getApplicationDocumentsDirectory()).path;
  }

  Future<List<FileItemModel>> getFiles(String path) async {
    try {
      final directory = Directory(path);
      if (!await directory.exists()) return [];
      final entities = await directory.list(followLinks: false).toList();
      final items = <FileItemModel>[];
      for (final entity in entities) {
        items.add(await _toModel(entity));
      }
      items.sort((a, b) {
        if (a.isDirectory != b.isDirectory) return a.isDirectory ? -1 : 1;
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      });
      return items;
    } catch (error) {
      throw FileOperationException('No se pudo listar la carpeta: $error');
    }
  }

  Future<void> openFile(String path) async {
    final result = await OpenFilex.open(path);
    if (result.type != ResultType.done) {
      throw FileOperationException(result.message);
    }
  }

  Future<void> createFolder(String parentPath, String folderName) async {
    final folder = Directory(_join(parentPath, folderName));
    if (await folder.exists()) {
      throw const FileOperationException('La carpeta ya existe.');
    }
    await folder.create(recursive: true);
  }

  Future<void> renameFile(String path, String newName) async {
    final entity = FileSystemEntity.typeSync(path) == FileSystemEntityType.directory
        ? Directory(path)
        : File(path);
    final parent = entity.parent.path;
    await entity.rename(_join(parent, newName));
  }

  Future<void> deleteFile(String path) async {
    final type = FileSystemEntity.typeSync(path);
    if (type == FileSystemEntityType.directory) {
      await Directory(path).delete(recursive: true);
    } else {
      await File(path).delete();
    }
  }

  Future<void> copyFile(String sourcePath, String destinationPath) async {
    final type = FileSystemEntity.typeSync(sourcePath);
    if (type == FileSystemEntityType.directory) {
      await _copyDirectory(Directory(sourcePath), Directory(destinationPath));
    } else {
      await File(sourcePath).copy(destinationPath);
    }
  }

  Future<void> moveFile(String sourcePath, String destinationPath) async {
    try {
      final type = FileSystemEntity.typeSync(sourcePath);
      if (type == FileSystemEntityType.directory) {
        await Directory(sourcePath).rename(destinationPath);
      } else {
        await File(sourcePath).rename(destinationPath);
      }
    } catch (_) {
      await copyFile(sourcePath, destinationPath);
      await deleteFile(sourcePath);
    }
  }

  Future<FileItemModel> getFileDetails(String path) async {
    final type = FileSystemEntity.typeSync(path);
    if (type == FileSystemEntityType.notFound) {
      throw const FileOperationException('El archivo no existe.');
    }
    return _toModel(type == FileSystemEntityType.directory ? Directory(path) : File(path));
  }

  Future<List<FileItemModel>> searchFiles(String rootPath, String query) async {
    final root = Directory(rootPath);
    if (!await root.exists() || query.trim().isEmpty) return [];
    final normalized = query.toLowerCase();
    final results = <FileItemModel>[];

    await for (final entity in root.list(recursive: true, followLinks: false)) {
      final name = entity.path.split(Platform.pathSeparator).last.toLowerCase();
      if (name.contains(normalized)) {
        results.add(await _toModel(entity));
        if (results.length >= 200) break;
      }
    }
    return results;
  }

  Future<List<FileItemModel>> getRecentFiles(String rootPath) async {
    final root = Directory(rootPath);
    if (!await root.exists()) return [];
    final results = <FileItemModel>[];
    await for (final entity in root.list(recursive: true, followLinks: false)) {
      if (FileSystemEntity.isFileSync(entity.path)) {
        results.add(await _toModel(entity));
      }
      if (results.length >= 300) break;
    }
    results.sort((a, b) => b.modifiedDate.compareTo(a.modifiedDate));
    return results.take(50).toList();
  }

  Future<FileItemModel> _toModel(FileSystemEntity entity) async {
    final stat = await entity.stat();
    final name = entity.path.split(Platform.pathSeparator).last;
    final isDirectory = stat.type == FileSystemEntityType.directory;
    return FileItemModel(
      id: entity.path,
      name: name,
      path: entity.path,
      parentPath: entity.parent.path,
      isDirectory: isDirectory,
      size: isDirectory ? 0 : stat.size,
      modifiedDate: stat.modified,
      extension: FileUtils.extensionOf(entity.path),
      type: FileUtils.typeFromPath(entity.path, isDirectory: isDirectory),
      isHidden: FileUtils.isHidden(entity.path),
      canRead: true,
      canWrite: true,
    );
  }

  Future<void> _copyDirectory(Directory source, Directory destination) async {
    await destination.create(recursive: true);
    await for (final entity in source.list(recursive: false)) {
      final newPath = _join(destination.path, entity.path.split(Platform.pathSeparator).last);
      if (entity is Directory) {
        await _copyDirectory(entity, Directory(newPath));
      } else if (entity is File) {
        await entity.copy(newPath);
      }
    }
  }

  String _join(String parent, String child) {
    final separator = Platform.pathSeparator;
    return parent.endsWith(separator) ? '$parent$child' : '$parent$separator$child';
  }
}
