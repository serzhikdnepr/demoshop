import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';

class AddToCart implements UseCase<void, ProductEntity> {
  final CartRepository repository;

  AddToCart(this.repository);

  @override
  Future<Either<Failure, void>> call(ProductEntity params) async {
    return await repository.addToCart(params);
  }
}

