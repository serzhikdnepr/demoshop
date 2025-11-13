import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';

class ClearCart implements UseCase<void, NoParams> {
  final CartRepository repository;

  ClearCart(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.clearCart();
  }
}

