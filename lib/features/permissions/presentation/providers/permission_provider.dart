import 'package:flutter/foundation.dart';

import '../../domain/usecases/check_storage_permission.dart';
import '../../domain/usecases/request_storage_permission.dart';

class PermissionProvider extends ChangeNotifier {
  PermissionProvider({
    required this.checkStoragePermission,
    required this.requestStoragePermission,
  });

  final CheckStoragePermission checkStoragePermission;
  final RequestStoragePermission requestStoragePermission;

  bool hasPermission = false;
  bool isLoading = false;

  Future<void> check() async {
    isLoading = true;
    notifyListeners();
    hasPermission = await checkStoragePermission();
    isLoading = false;
    notifyListeners();
  }

  Future<void> request() async {
    isLoading = true;
    notifyListeners();
    hasPermission = await requestStoragePermission();
    isLoading = false;
    notifyListeners();
  }
}
