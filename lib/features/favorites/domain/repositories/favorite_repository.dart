import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

abstract class FavoriteRepository {
  Future<Either<Failure, List<ProductEntity>>> getFavorites();
  Future<Either<Failure, void>> addFavorite(ProductEntity product);
  Future<Either<Failure, void>> removeFavorite(int productId);
  Future<Either<Failure, bool>> isFavorite(int productId);
}

