import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/favorites/domain/usecases/add_favorite.dart';
import 'package:test_shop/features/favorites/domain/usecases/get_favorites.dart';
import 'package:test_shop/features/favorites/domain/usecases/is_favorite.dart';
import 'package:test_shop/features/favorites/domain/usecases/remove_favorite.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final GetFavorites getFavorites;
  final AddFavorite addFavorite;
  final RemoveFavorite removeFavorite;
  final IsFavorite isFavorite;

  FavoriteCubit({
    required this.getFavorites,
    required this.addFavorite,
    required this.removeFavorite,
    required this.isFavorite,
  }) : super(FavoriteInitial());

  Future<void> loadFavorites() async {
    debugPrint('[FavoriteCubit] loadFavorites');
    emit(FavoriteLoading());
    final failureOrFavorites = await getFavorites(NoParams());
    failureOrFavorites.fold(
      (failure) {
        debugPrint('[FavoriteCubit] loadFavorites failed: $failure');
        emit(const FavoriteError(message: 'Failed to load favorites'));
      },
      (favorites) {
        debugPrint('[FavoriteCubit] loadFavorites success count=${favorites.length}');
        emit(FavoriteLoaded(allFavorites: favorites, filteredFavorites: favorites));
      },
    );
  }

  void search(String query) {
    final current = state;
    if (current is FavoriteLoaded) {
      if (query.isEmpty) {
        emit(current.copyWith(filteredFavorites: current.allFavorites));
      } else {
        final filtered = current.allFavorites
            .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
        emit(current.copyWith(filteredFavorites: filtered));
      }
    }
  }

  Future<void> toggleFavorite(ProductEntity product) async {
    debugPrint('[FavoriteCubit] toggleFavorite id=${product.id}');
    final isFav = await isFavorite(product.id);
    isFav.fold(
      (failure) {
        debugPrint('[FavoriteCubit] isFavorite failed: $failure');
        emit(const FavoriteError(message: 'Failed to check favorite status'));
      },
      (isFavoriteFlag) async {
        if (isFavoriteFlag) {
          debugPrint('[FavoriteCubit] removing ${product.id}');
          await removeFavorite(product.id);
        } else {
          debugPrint('[FavoriteCubit] adding ${product.id}');
          await addFavorite(product);
        }
        await loadFavorites();
      },
    );
  }
}
