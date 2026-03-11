import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_cafe_frontend/src/app.dart';
import 'package:smart_cafe_frontend/src/core/di/injector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceRegistry.bootstrap();
  runApp(const ProviderScope(child: SmartCafeApp()));
}
