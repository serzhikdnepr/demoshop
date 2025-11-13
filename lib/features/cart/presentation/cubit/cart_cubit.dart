import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/usecases/add_to_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/clear_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/get_cart_items.dart';
import 'package:test_shop/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:test_shop/features/cart/domain/usecases/update_cart_quantity.dart';
import 'package:test_shop/features/cart/presentation/cubit/cart_state.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartItems getCartItems;
  final AddToCart addToCart;
  final UpdateCartQuantity updateCartQuantity;
  final RemoveFromCart removeFromCart;
  final ClearCart clearCart;

  CartCubit({
    required this.getCartItems,
    required this.addToCart,
    required this.updateCartQuantity,
    required this.removeFromCart,
    required this.clearCart,
  }) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    final failureOrItems = await getCartItems(NoParams());
    failureOrItems.fold(
      (failure) => emit(const CartError(message: 'Failed to load cart')),
      (items) {
        final total = items.fold<double>(
            0, (sum, item) => sum + item.product.price * item.quantity);
        emit(CartLoaded(items: items, total: total));
      },
    );
  }

  Future<void> addProductToCart(ProductEntity product) async {
    await addToCart(product);
    loadCart();
  }

  Future<void> updateItemQuantity(int productId, int quantity) async {
    if (quantity > 0) {
      await updateCartQuantity(
          UpdateCartParams(productId: productId, quantity: quantity));
    } else {
      await removeFromCart(productId);
    }
    loadCart();
  }

  Future<void> clearCartItems() async {
    await clearCart(NoParams());
    loadCart();
  }
}
