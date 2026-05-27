abstract class PermissionRepository {
  Future<bool> hasStoragePermission();
  Future<bool> requestStoragePermission();
  Future<void> openPermissionSettings();
}
