import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/exceptions.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/cart/data/datasources/cart_local_datasource.dart';
import 'package:test_shop/features/cart/domain/entities/cart_item_entity.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, void>> addToCart(ProductEntity product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        title: product.title,
        description: product.description,
        price: product.price,
        detailDescription: product.detailDescription,
      );
      await localDataSource.addToCart(productModel);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<CartItemEntity>>> getCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      return Right(items);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart(int productId) async {
    try {
      await localDataSource.updateQuantity(productId, 0);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateQuantity(
    int productId,
    int quantity,
  ) async {
    try {
      await localDataSource.updateQuantity(productId, quantity);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
