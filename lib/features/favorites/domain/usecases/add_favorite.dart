import '../../data/datasources/favorites_local_datasource.dart';

class AddFavorite {
  const AddFavorite(this.datasource);

  final FavoritesLocalDatasource datasource;

  Future<void> call(String path) => datasource.add(path);
}
