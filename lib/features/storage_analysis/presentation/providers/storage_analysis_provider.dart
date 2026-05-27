import 'package:flutter/foundation.dart';

import '../../domain/entities/storage_category.dart';
import '../../domain/usecases/analyze_storage.dart';

class StorageAnalysisProvider extends ChangeNotifier {
  StorageAnalysisProvider({required this.analyzeStorage});

  final AnalyzeStorage analyzeStorage;

  List<StorageCategory> categories = [];
  bool isLoading = false;

  Future<void> load(String rootPath) async {
    isLoading = true;
    notifyListeners();
    categories = await analyzeStorage(rootPath);
    isLoading = false;
    notifyListeners();
  }
}
