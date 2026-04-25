import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nurturea/app/app.dart';
import 'package:path_provider/path_provider.dart' as path_provider;

/// Constants for Hive box names used throughout the app
class HiveBoxes {
  static const String onboarding = 'onboarding';
  static const String user = 'user';
  static const String recovery = 'recovery';
  static const String dailyCheckins = 'daily_checkins';
  static const String settings = 'settings';
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Initialize Hive for local storage
  final appDocDir = await path_provider.getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocDir.path);
  
  // Register Hive adapters (we'll use manual serialization for complex models)
  
  // Open all required Hive boxes
  await Future.wait([
    Hive.openBox(HiveBoxes.onboarding),
    Hive.openBox(HiveBoxes.user),
    Hive.openBox(HiveBoxes.recovery),
    Hive.openBox(HiveBoxes.dailyCheckins),
    Hive.openBox(HiveBoxes.settings),
  ]);
  
  runApp(
    const ProviderScope(
      child: App(),
    ),
  );
}