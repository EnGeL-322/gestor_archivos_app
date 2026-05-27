import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../../shared/models/action_result.dart';
import '../../domain/entities/file_item.dart';
import '../../domain/usecases/copy_file.dart';
import '../../domain/usecases/create_folder.dart';
import '../../domain/usecases/delete_file.dart';
import '../../domain/usecases/get_file_details.dart';
import '../../domain/usecases/get_files.dart';
import '../../domain/usecases/move_file.dart';
import '../../domain/usecases/open_file.dart';
import '../../domain/usecases/rename_file.dart';

enum FileSortMode { name, size, date, type }

class FileExplorerProvider extends ChangeNotifier {
  FileExplorerProvider({
    required this.getFiles,
    required this.openFileUseCase,
    required this.createFolderUseCase,
    required this.renameFileUseCase,
    required this.deleteFileUseCase,
    required this.copyFileUseCase,
    required this.moveFileUseCase,
    required this.getFileDetailsUseCase,
  });

  final GetFiles getFiles;
  final OpenFile openFileUseCase;
  final CreateFolder createFolderUseCase;
  final RenameFile renameFileUseCase;
  final DeleteFile deleteFileUseCase;
  final CopyFile copyFileUseCase;
  final MoveFile moveFileUseCase;
  final GetFileDetails getFileDetailsUseCase;

  String currentPath = Platform.isAndroid ? '/storage/emulated/0' : Directory.current.path;
  List<FileItem> files = [];
  Set<String> selectedPaths = {};
  bool isLoading = false;
  bool gridView = false;
  bool showHiddenFiles = false;
  FileSortMode sortMode = FileSortMode.name;
  String? errorMessage;

  Future<void> loadPath([String? path]) async {
    currentPath = path ?? currentPath;
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      files = await getFiles(currentPath);
      _applyFilters();
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> open(FileItem item) async {
    if (item.isDirectory) {
      await loadPath(item.path);
      return;
    }
    await openFileUseCase(item.path);
  }

  Future<void> goBack() async {
    final parent = Directory(currentPath).parent.path;
    if (parent != currentPath) await loadPath(parent);
  }

  void toggleSelection(FileItem item) {
    selectedPaths.contains(item.path) ? selectedPaths.remove(item.path) : selectedPaths.add(item.path);
    notifyListeners();
  }

  void clearSelection() {
    selectedPaths.clear();
    notifyListeners();
  }

  void toggleGridView() {
    gridView = !gridView;
    notifyListeners();
  }

  void setSortMode(FileSortMode mode) {
    sortMode = mode;
    _applyFilters();
    notifyListeners();
  }

  void setShowHiddenFiles(bool value) {
    showHiddenFiles = value;
    _applyFilters();
    notifyListeners();
  }

  Future<ActionResult<void>> createFolder(String name) => _run(() async {
        await createFolderUseCase(currentPath, name);
        await loadPath();
      });

  Future<ActionResult<void>> rename(FileItem item, String newName) => _run(() async {
        await renameFileUseCase(item.path, newName);
        await loadPath();
      });

  Future<ActionResult<void>> delete(FileItem item) => _run(() async {
        await deleteFileUseCase(item.path);
        selectedPaths.remove(item.path);
        await loadPath();
      });

  Future<FileItem?> details(FileItem item) async {
    try {
      return await getFileDetailsUseCase(item.path);
    } catch (_) {
      return null;
    }
  }

  Future<ActionResult<void>> copySelectedTo(String destinationPath) => _run(() async {
        for (final path in selectedPaths) {
          final name = path.split(Platform.pathSeparator).last;
          await copyFileUseCase(path, _join(destinationPath, name));
        }
        clearSelection();
      });

  Future<ActionResult<void>> moveSelectedTo(String destinationPath) => _run(() async {
        for (final path in selectedPaths) {
          final name = path.split(Platform.pathSeparator).last;
          await moveFileUseCase(path, _join(destinationPath, name));
        }
        clearSelection();
        await loadPath();
      });

  Future<ActionResult<void>> _run(Future<void> Function() action) async {
    try {
      await action();
      return ActionResult.success();
    } catch (error) {
      return ActionResult.failure(error.toString());
    }
  }

  void _applyFilters() {
    var result = files;
    if (!showHiddenFiles) {
      result = result.where((file) => !file.isHidden).toList();
    }
    result.sort((a, b) {
      if (a.isDirectory != b.isDirectory) return a.isDirectory ? -1 : 1;
      return switch (sortMode) {
        FileSortMode.name => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        FileSortMode.size => b.size.compareTo(a.size),
        FileSortMode.date => b.modifiedDate.compareTo(a.modifiedDate),
        FileSortMode.type => a.type.name.compareTo(b.type.name),
      };
    });
    files = result;
  }

  String _join(String parent, String child) {
    final separator = Platform.pathSeparator;
    return parent.endsWith(separator) ? '$parent$child' : '$parent$separator$child';
  }
}
