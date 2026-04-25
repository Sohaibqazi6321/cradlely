import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:cradlely/core/constants/app_constants.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_model.dart';
import 'package:cradlely/main.dart';

class OnboardingRepository {
  final Dio _dio;
  
  OnboardingRepository({
    required Dio dio,
  }) : _dio = dio;
  
  // Save onboarding data locally - convert to JSON for Hive
  Future<void> saveOnboardingLocally(OnboardingModel onboarding) async {
    final box = Hive.box(HiveBoxes.onboarding);
    await box.put('current_onboarding', jsonEncode(onboarding.toJson()));
  }
  
  // Get onboarding data from local storage - convert from JSON
  OnboardingModel? getOnboardingLocally() {
    final box = Hive.box(HiveBoxes.onboarding);
    final data = box.get('current_onboarding');
    if (data != null) {
      return OnboardingModel.fromJson(jsonDecode(data));
    }
    return null;
  }
  
  // Check if onboarding is completed
  bool isOnboardingCompleted() {
    final box = Hive.box(HiveBoxes.onboarding);
    return box.containsKey('current_onboarding');
  }
  
  // Submit onboarding data to API
  Future<bool> submitOnboarding(OnboardingModel onboarding) async {
    try {
      // Save locally first (as JSON string)
      await saveOnboardingLocally(onboarding);
      
      // TODO: Implement API submission when backend is ready
      // For now, just return success after local save
      return true;
    } catch (e) {
      throw Exception('Failed to submit onboarding data: $e');
    }
  }
  
  // Clear onboarding data (for testing or reset)
  Future<void> clearOnboardingData() async {
    final box = Hive.box(HiveBoxes.onboarding);
    await box.clear();
  }
} 