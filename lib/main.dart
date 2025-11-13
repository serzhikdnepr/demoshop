import 'package:flutter/material.dart';
import 'package:test_shop/app/app.dart';
import 'package:test_shop/app/di/injector.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const App());
}

