import '../../data/datasources/favorites_local_datasource.dart';

class GetFavorites {
  const GetFavorites(this.datasource);

  final FavoritesLocalDatasource datasource;

  Future<List<String>> call() => datasource.getAll();
}
