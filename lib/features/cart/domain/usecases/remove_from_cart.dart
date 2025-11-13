import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';

class RemoveFromCart implements UseCase<void, int> {
  final CartRepository repository;

  RemoveFromCart(this.repository);

  @override
  Future<Either<Failure, void>> call(int params) async {
    return await repository.removeFromCart(params);
  }
}

