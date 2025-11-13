import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/core/usecases/usecase.dart';
import 'package:test_shop/features/settings/domain/usecases/get_theme.dart';
import 'package:test_shop/features/settings/domain/usecases/set_theme.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final GetTheme getTheme;
  final SetTheme setTheme;

  ThemeCubit({required this.getTheme, required this.setTheme})
      : super(ThemeMode.system);

  Future<void> getThemeMode() async {
    final result = await getTheme(NoParams());
    result.fold(
      (failure) => emit(ThemeMode.system),
      (themeMode) => emit(themeMode),
    );
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await setTheme(themeMode);
    emit(themeMode);
  }
}

