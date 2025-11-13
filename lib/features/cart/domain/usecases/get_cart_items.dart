import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/entities/cart_item_entity.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';

class GetCartItems implements UseCase<List<CartItemEntity>, NoParams> {
  final CartRepository repository;

  GetCartItems(this.repository);

  @override
  Future<Either<Failure, List<CartItemEntity>>> call(NoParams params) async {
    return await repository.getCartItems();
  }
}

