import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/catalog/domain/entities/product_entity.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';

class GetFavorites implements UseCase<List<ProductEntity>, NoParams> {
  final FavoriteRepository repository;

  GetFavorites(this.repository);

  @override
  Future<Either<Failure, List<ProductEntity>>> call(NoParams params) async {
    return await repository.getFavorites();
  }
}

