import 'package:flutter/foundation.dart';

import '../../../file_explorer/domain/entities/file_item.dart';
import '../../domain/usecases/search_files.dart';

class SearchProvider extends ChangeNotifier {
  SearchProvider({required this.searchFilesUseCase});

  final SearchFiles searchFilesUseCase;

  List<FileItem> results = [];
  FileType? filter;
  bool isLoading = false;
  String query = '';

  Future<void> search(String rootPath, String value) async {
    query = value;
    isLoading = true;
    notifyListeners();
    results = await searchFilesUseCase(rootPath, value);
    _applyFilter();
    isLoading = false;
    notifyListeners();
  }

  void setFilter(FileType? value) {
    filter = value;
    _applyFilter();
    notifyListeners();
  }

  void _applyFilter() {
    if (filter != null) {
      results = results.where((item) => item.type == filter).toList();
    }
  }
}
