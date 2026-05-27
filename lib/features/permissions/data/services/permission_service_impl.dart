import 'package:permission_handler/permission_handler.dart';

import '../../domain/repositories/permission_repository.dart';

class PermissionServiceImpl implements PermissionRepository {
  @override
  Future<bool> hasStoragePermission() async {
    final manageStorage = await Permission.manageExternalStorage.status;
    final storage = await Permission.storage.status;
    final photos = await Permission.photos.status;
    final videos = await Permission.videos.status;
    final audio = await Permission.audio.status;
    return manageStorage.isGranted ||
        storage.isGranted ||
        photos.isGranted ||
        videos.isGranted ||
        audio.isGranted;
  }

  @override
  Future<bool> requestStoragePermission() async {
    final storage = await Permission.storage.request();
    final photos = await Permission.photos.request();
    final videos = await Permission.videos.request();
    final audio = await Permission.audio.request();
    final manageStorage = await Permission.manageExternalStorage.request();
    return storage.isGranted ||
        photos.isGranted ||
        videos.isGranted ||
        audio.isGranted ||
        manageStorage.isGranted;
  }

  @override
  Future<void> openPermissionSettings() => openAppSettings();
}
