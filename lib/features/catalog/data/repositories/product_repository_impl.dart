import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/exceptions.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/catalog/data/datasources/product_remote_datasource.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/catalog/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts() async {
    try {
      final remoteProducts = await remoteDataSource.getProducts();
      return Right(remoteProducts);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductDetails(int id) async {
    try {
      final remoteProduct = await remoteDataSource.getProductDetails(id);
      return Right(remoteProduct);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}

