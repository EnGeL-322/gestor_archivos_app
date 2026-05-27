class FavoritesLocalDatasource {
  final Set<String> _paths = {};

  Future<void> add(String path) async => _paths.add(path);
  Future<void> remove(String path) async => _paths.remove(path);
  Future<List<String>> getAll() async => _paths.toList();
}
