import '../repositories/permission_repository.dart';

class RequestStoragePermission {
  const RequestStoragePermission(this.repository);

  final PermissionRepository repository;

  Future<bool> call() => repository.requestStoragePermission();
}
