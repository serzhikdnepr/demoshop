import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/settings/domain/repositories/theme_repository.dart';

class SetTheme implements UseCase<void, ThemeMode> {
  final ThemeRepository repository;

  SetTheme(this.repository);

  @override
  Future<Either<Failure, void>> call(ThemeMode params) async {
    return await repository.setTheme(params);
  }
}

