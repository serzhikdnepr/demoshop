import 'package:shared_preferences/shared_preferences.dart';

abstract class ThemeLocalDataSource {
  Future<String> getTheme();
  Future<void> setTheme(String theme);
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  final SharedPreferences sharedPreferences;

  ThemeLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<String> getTheme() {
    final theme = sharedPreferences.getString('theme');
    return Future.value(theme ?? 'system');
  }

  @override
  Future<void> setTheme(String theme) {
    return sharedPreferences.setString('theme', theme);
  }
}

