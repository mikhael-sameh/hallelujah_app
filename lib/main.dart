import 'package:flutter/material.dart';
import 'app/app.dart';
import 'app/di/injection.dart';
import 'core/storage/hive_cache.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await HiveCache.init();
  await initDependencies();
  
  runApp(const HallelujahApp());
}
