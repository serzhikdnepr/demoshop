import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:test_shop/core/error/failure.dart';
import 'package:test_shop/features/settings/data/datasources/theme_local_datasource.dart';
import 'package:test_shop/features/settings/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final ThemeLocalDataSource localDataSource;

  ThemeRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, ThemeMode>> getTheme() async {
    try {
      final theme = await localDataSource.getTheme();
      return Right(_stringToThemeMode(theme));
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> setTheme(ThemeMode theme) async {
    try {
      final result = await localDataSource.setTheme(_themeModeToString(theme));
      return Right(result);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  ThemeMode _stringToThemeMode(String theme) {
    switch (theme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String _themeModeToString(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      default:
        return 'system';
    }
  }
}

