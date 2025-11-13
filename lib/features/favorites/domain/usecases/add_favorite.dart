import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';

class AddFavorite implements UseCase<void, ProductEntity> {
  final FavoriteRepository repository;

  AddFavorite(this.repository);

  @override
  Future<Either<Failure, void>> call(ProductEntity params) async {
    return await repository.addFavorite(params);
  }
}

