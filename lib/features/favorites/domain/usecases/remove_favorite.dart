import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';

class RemoveFavorite implements UseCase<void, int> {
  final FavoriteRepository repository;

  RemoveFavorite(this.repository);

  @override
  Future<Either<Failure, void>> call(int params) async {
    return await repository.removeFavorite(params);
  }
}

