import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/catalog/domain/usecases/get_products.dart';
import 'package:test_shop/features/catalog/presentation/cubit/product_list_state.dart';

class ProductListCubit extends Cubit<ProductListState> {
  final GetProducts getProducts;

  ProductListCubit({required this.getProducts}) : super(ProductListInitial());

  Future<void> fetchProducts() async {
    emit(ProductListLoading());
    final failureOrProducts = await getProducts(NoParams());
    failureOrProducts.fold(
      (failure) => emit(const ProductListError(message: 'Failed to fetch products')),
      (products) => emit(ProductListLoaded(
        allProducts: products,
        filteredProducts: products,
      )),
    );
  }

  void search(String query) {
    if (state is ProductListLoaded) {
      final loadedState = state as ProductListLoaded;
      if (query.isEmpty) {
        emit(loadedState.copyWith(filteredProducts: loadedState.allProducts));
      } else {
        final filtered = loadedState.allProducts
            .where((product) =>
                product.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
        emit(loadedState.copyWith(filteredProducts: filtered));
      }
    }
  }
}

