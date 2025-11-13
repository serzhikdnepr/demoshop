import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/catalog/domain/usecases/get_product_details.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_details_state.dart';
import 'package:test_shop/features/favorites/domain/usecases/is_favorite.dart';
import 'package:test_shop/features/favorites/presentation/cubit/favorite_cubit.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetails getProductDetails;
  final IsFavorite isFavorite;
  final FavoriteCubit favoriteCubit;
  bool _toggling = false;
  StreamSubscription? _favSub;

  ProductDetailsCubit({
    required this.getProductDetails,
    required this.isFavorite,
    required this.favoriteCubit,
  }) : super(ProductDetailsInitial());

  Future<void> fetchProductDetails(int id) async {
    emit(ProductDetailsLoading());
    final failureOrProduct = await getProductDetails(Params(id: id));
    failureOrProduct.fold(
      (failure) => emit(
        const ProductDetailsError(message: 'Failed to fetch product details'),
      ),
      (product) async {
        final favRes = await isFavorite(id);
        favRes.fold(
          (l) =>
              emit(ProductDetailsLoaded(product: product, isFavorite: false)),
          (r) => emit(ProductDetailsLoaded(product: product, isFavorite: r)),
        );
        // Подписка на изменения избранного для актуализации флага
        _favSub?.cancel();
        _favSub = favoriteCubit.stream.listen((favState) async {
          final current = state;
          if (current is! ProductDetailsLoaded) return;
          // Быстро сверяем через usecase, можно оптимизировать получением списка из favState
          final res = await isFavorite(current.product.id);
          res.fold((_) {}, (flag) {
            if (flag != current.isFavorite) {
              emit(
                ProductDetailsLoaded(
                  product: current.product,
                  isFavorite: flag,
                ),
              );
            }
          });
        });
      },
    );
  }

  Future<void> toggleFavorite(ProductEntity product) async {
    if (_toggling) return;
    _toggling = true;
    final current = state;
    if (current is! ProductDetailsLoaded) {
      _toggling = false;
      return;
    }

    final target = !current.isFavorite;
    emit(ProductDetailsLoaded(product: current.product, isFavorite: target));
    await favoriteCubit.toggleFavorite(product);
    _toggling = false;
  }

  @override
  Future<void> close() async {
    await _favSub?.cancel();
    return super.close();
  }
}
