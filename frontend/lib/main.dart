import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/app/app.dart';
import 'package:cradlely/core/theme/app_theme.dart';
import 'package:cradlely/core/constants/app_constants.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_model.dart';
import 'package:cradlely/features/recovery/domain/models/recovery_model.dart';
import 'package:dio/dio.dart';

// Service providers
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {'Content-Type': 'application/json'},
    ),
  );
  return dio;
});

final onboardingBoxProvider = Provider<Box<OnboardingModel>>((ref) {
  throw UnimplementedError('Hive box not initialized');
});

final recoveryPlanBoxProvider = Provider<Box<RecoveryPlanModel>>((ref) {
  throw UnimplementedError('Hive box not initialized');
});

final activitiesBoxProvider = Provider<Box<DailyActivityModel>>((ref) {
  throw UnimplementedError('Hive box not initialized');
});

final checkInsBoxProvider = Provider<Box<DailyCheckInModel>>((ref) {
  throw UnimplementedError('Hive box not initialized');
});

final contentBoxProvider = Provider<Box<ContentItemModel>>((ref) {
  throw UnimplementedError('Hive box not initialized');
});

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Register Hive adapters
  Hive.registerAdapter(OnboardingModelAdapter());
  Hive.registerAdapter(RecoveryPlanModelAdapter());
  Hive.registerAdapter(DailyActivityModelAdapter());
  Hive.registerAdapter(DailyCheckInModelAdapter());
  Hive.registerAdapter(ContentItemModelAdapter());
  
  // Open Hive boxes
  final onboardingBox = await Hive.openBox<OnboardingModel>(AppConstants.onboardingBoxName);
  final recoveryPlanBox = await Hive.openBox<RecoveryPlanModel>(AppConstants.recoveryPlanBoxName);
  final activitiesBox = await Hive.openBox<DailyActivityModel>(AppConstants.activitiesBoxName);
  final checkInsBox = await Hive.openBox<DailyCheckInModel>(AppConstants.checkInsBoxName);
  final contentBox = await Hive.openBox<ContentItemModel>(AppConstants.contentBoxName);
  
  runApp(
    ProviderScope(
      overrides: [
        onboardingBoxProvider.overrideWithValue(onboardingBox),
        recoveryPlanBoxProvider.overrideWithValue(recoveryPlanBox),
        activitiesBoxProvider.overrideWithValue(activitiesBox),
        checkInsBoxProvider.overrideWithValue(checkInsBox),
        contentBoxProvider.overrideWithValue(contentBox),
      ],
      child: const CradlelyApp(),
    ),
  );
}

class CradlelyApp extends ConsumerWidget {
  const CradlelyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const App(),
    );
  }
} 