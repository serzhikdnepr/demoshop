import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/cart/domain/repositories/cart_repository.dart';

class UpdateCartQuantity implements UseCase<void, UpdateCartParams> {
  final CartRepository repository;

  UpdateCartQuantity(this.repository);

  @override
  Future<Either<Failure, void>> call(UpdateCartParams params) async {
    return await repository.updateQuantity(params.productId, params.quantity);
  }
}

class UpdateCartParams extends Equatable {
  final int productId;
  final int quantity;

  const UpdateCartParams({required this.productId, required this.quantity});

  @override
  List<Object> get props => [productId, quantity];
}

