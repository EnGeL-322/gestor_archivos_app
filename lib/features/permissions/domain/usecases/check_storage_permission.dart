import '../repositories/permission_repository.dart';

class CheckStoragePermission {
  const CheckStoragePermission(this.repository);

  final PermissionRepository repository;

  Future<bool> call() => repository.hasStoragePermission();
}
