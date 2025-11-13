import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_shop/features/cart/data/models/cart_item_model.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<void> addToCart(ProductModel product);
  Future<void> updateQuantity(int productId, int quantity);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const _cartKey = 'cart';

  CartLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<CartItemModel>> getCartItems() {
    final jsonStringList = sharedPreferences.getStringList(_cartKey);
    if (jsonStringList != null) {
      final items = jsonStringList
          .map((jsonString) => CartItemModel.fromJson(json.decode(jsonString)))
          .toList();
      return Future.value(items);
    } else {
      return Future.value([]);
    }
  }

  @override
  Future<void> addToCart(ProductModel product) async {
    final items = await getCartItems();
    final existingIndex = items.indexWhere((item) => item.product.id == product.id);
    if (existingIndex != -1) {
      final CartItemModel currentItem = items[existingIndex];
      items[existingIndex] = currentItem.copyWith(quantity: currentItem.quantity + 1);
    } else {
      items.add(CartItemModel(product: product, quantity: 1));
    }
    await _saveCart(items);
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
    final items = await getCartItems();
    final existingIndex = items.indexWhere((item) => item.product.id == productId);
    if (existingIndex != -1) {
      if (quantity > 0) {
        items[existingIndex] = items[existingIndex].copyWith(quantity: quantity);
      } else {
        items.removeAt(existingIndex);
      }
      await _saveCart(items);
    }
  }

  @override
  Future<void> clearCart() async {
    await sharedPreferences.remove(_cartKey);
  }

  Future<void> _saveCart(List<CartItemModel> items) {
    final jsonStringList = items.map((item) => json.encode(item.toJson())).toList();
    return sharedPreferences.setStringList(_cartKey, jsonStringList);
  }
}

