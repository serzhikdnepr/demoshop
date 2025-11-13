import 'package:dartz/dartz.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/favorites/domain/repositories/favorite_repository.dart';

class IsFavorite implements UseCase<bool, int> {
  final FavoriteRepository repository;

  IsFavorite(this.repository);

  @override
  Future<Either<Failure, bool>> call(int params) async {
    return await repository.isFavorite(params);
  }
}

