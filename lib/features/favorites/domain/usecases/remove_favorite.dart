import '../../data/datasources/favorites_local_datasource.dart';

class RemoveFavorite {
  const RemoveFavorite(this.datasource);

  final FavoritesLocalDatasource datasource;

  Future<void> call(String path) => datasource.remove(path);
}
