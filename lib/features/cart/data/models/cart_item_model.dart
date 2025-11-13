import 'package:test_shop/features/cart/domain/entities/cart_item_entity.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';

import '../../../catalog/domain/entities/product_entity.dart';

class CartItemModel extends CartItemEntity {
  const CartItemModel({
    required ProductModel super.product,
    required super.quantity,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product': (product as ProductModel).toJson(),
      'quantity': quantity,
    };
  }

  @override
  CartItemModel copyWith({
    ProductEntity? product,
    int? quantity,
  }) {
    return CartItemModel(
      product: (product ?? this.product) as ProductModel,
      quantity: quantity ?? this.quantity,
    );
  }
}
