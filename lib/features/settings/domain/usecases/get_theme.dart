import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/settings/domain/repositories/theme_repository.dart';

class GetTheme implements UseCase<ThemeMode, NoParams> {
  final ThemeRepository repository;

  GetTheme(this.repository);

  @override
  Future<Either<Failure, ThemeMode>> call(NoParams params) async {
    return await repository.getTheme();
  }
}

