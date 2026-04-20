import 'package:flutter/material.dart';
import 'package:test_task/core/widget/app.dart';
import 'package:test_task/core/di/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
