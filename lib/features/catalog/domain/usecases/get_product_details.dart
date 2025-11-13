import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/catalog/domain/repositories/product_repository.dart';

class GetProductDetails implements UseCase<ProductEntity, Params> {
  final ProductRepository repository;

  GetProductDetails(this.repository);

  @override
  Future<Either<Failure, ProductEntity>> call(Params params) async {
    return await repository.getProductDetails(params.id);
  }
}

class Params extends Equatable {
  final int id;

  const Params({required this.id});

  @override
  List<Object> get props => [id];
}

