import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';

abstract class FavoriteLocalDataSource {
  Future<List<ProductModel>> getFavorites();

  Future<void> addFavorite(ProductModel product);

  Future<void> removeFavorite(int productId);

  Future<bool> isFavorite(int productId);
}

class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const _favoritesKey = 'favorites';

  FavoriteLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<ProductModel>> getFavorites() {
    final jsonStringList = sharedPreferences.getStringList(_favoritesKey);
    if (jsonStringList != null) {
      final products = jsonStringList
          .map((jsonString) => ProductModel.fromJson(json.decode(jsonString)))
          .toList();
      return Future.value(products);
    } else {
      return Future.value([]);
    }
  }

  @override
  Future<void> addFavorite(ProductModel product) async {
    final favorites = await getFavorites();
    if (!favorites.any((p) => p.id == product.id)) {
      favorites.add(product);
      await _saveFavorites(favorites);
    }
  }

  @override
  Future<void> removeFavorite(int productId) async {
    final favorites = await getFavorites();
    favorites.removeWhere((p) => p.id == productId);
    await _saveFavorites(favorites);
  }

  @override
  Future<bool> isFavorite(int productId) async {
    final favorites = await getFavorites();
    return favorites.any((p) => p.id == productId);
  }

  Future<void> _saveFavorites(List<ProductModel> favorites) {
    final jsonStringList = favorites
        .map((p) => json.encode(p.toJson()))
        .toList();
    return sharedPreferences.setStringList(_favoritesKey, jsonStringList);
  }
}
