import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> getProducts();
  Future<Either<Failure, ProductEntity>> getProductDetails(int id);
}

