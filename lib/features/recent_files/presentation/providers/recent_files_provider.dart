import 'package:flutter/foundation.dart';

import '../../../file_explorer/domain/entities/file_item.dart';
import '../../domain/usecases/get_recent_files.dart';

class RecentFilesProvider extends ChangeNotifier {
  RecentFilesProvider({required this.getRecentFiles});

  final GetRecentFiles getRecentFiles;

  List<FileItem> files = [];
  bool isLoading = false;

  Future<void> load(String rootPath) async {
    isLoading = true;
    notifyListeners();
    files = await getRecentFiles(rootPath);
    isLoading = false;
    notifyListeners();
  }
}
