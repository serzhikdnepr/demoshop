import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:test_shop/core/error/failure.dart';

abstract class ThemeRepository {
  Future<Either<Failure, ThemeMode>> getTheme();
  Future<Either<Failure, void>> setTheme(ThemeMode theme);
}

