import 'package:flutter/foundation.dart';

import '../../domain/usecases/add_favorite.dart';
import '../../domain/usecases/get_favorites.dart';
import '../../domain/usecases/remove_favorite.dart';

class FavoritesProvider extends ChangeNotifier {
  FavoritesProvider({
    required this.addFavorite,
    required this.removeFavorite,
    required this.getFavorites,
  });

  final AddFavorite addFavorite;
  final RemoveFavorite removeFavorite;
  final GetFavorites getFavorites;

  List<String> paths = [];

  Future<void> load() async {
    paths = await getFavorites();
    notifyListeners();
  }

  Future<void> toggle(String path) async {
    paths.contains(path) ? await removeFavorite(path) : await addFavorite(path);
    await load();
  }
}
