import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/exceptions.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/favorites/data/datasources/favorite_local_datasource.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';
import 'package:test_shop/features/catalog/data/models/product_model.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteLocalDataSource localDataSource;

  FavoriteRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, void>> addFavorite(ProductEntity product) async {
    try {
      final productModel = ProductModel(
        id: product.id,
        title: product.title,
        description: product.description,
        price: product.price, detailDescription: product.detailDescription,
      );
      await localDataSource.addFavorite(productModel);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getFavorites() async {
    try {
      final favorites = await localDataSource.getFavorites();
      return Right(favorites.cast<ProductEntity>());
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> isFavorite(int productId) async {
    try {
      final isFav = await localDataSource.isFavorite(productId);
      return Right(isFav);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> removeFavorite(int productId) async {
    try {
      await localDataSource.removeFavorite(productId);
      return const Right(null);
    } on CacheException {
      return Left(CacheFailure());
    }
  }
}
