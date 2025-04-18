import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:cradlely/core/constants/app_constants.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_model.dart';

class OnboardingRepository {
  final Dio _dio;
  final Box<OnboardingModel> _onboardingBox;
  
  OnboardingRepository({
    required Dio dio,
    required Box<OnboardingModel> onboardingBox,
  })  : _dio = dio,
        _onboardingBox = onboardingBox;
  
  // Save onboarding data locally
  Future<void> saveOnboardingLocally(OnboardingModel onboarding) async {
    await _onboardingBox.put('current_onboarding', onboarding);
  }
  
  // Get onboarding data from local storage
  OnboardingModel? getOnboardingLocally() {
    return _onboardingBox.get('current_onboarding');
  }
  
  // Check if onboarding is completed
  bool isOnboardingCompleted() {
    return _onboardingBox.containsKey('current_onboarding');
  }
  
  // Submit onboarding data to API
  Future<Map<String, dynamic>> submitOnboarding(OnboardingModel onboarding) async {
    try {
      // Format time values correctly for API
      final apiData = onboarding.toJson();
      
      // Convert the request data format
      final response = await _dio.post(
        '${AppConstants.apiBaseUrl}/api/v1/onboarding/submit',
        data: apiData,
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Save the server response (which includes tags and recovery profile)
        final responseData = response.data;
        
        // Update local onboarding with server-generated data
        final updatedOnboarding = onboarding.copyWith(
          id: responseData['user_id'],
          onboardingTags: List<String>.from(responseData['onboarding_tags']),
          recoveryProfile: responseData['recovery_profile'],
        );
        
        // Save updated data locally
        await saveOnboardingLocally(updatedOnboarding);
        
        return responseData;
      } else {
        throw Exception('Failed to submit onboarding data: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('API Error: ${e.response?.statusCode} - ${e.response?.data}');
      } else {
        throw Exception('Connection Error: ${e.message}');
      }
    } catch (e) {
      // If API call fails but we want to save locally anyway
      if (onboarding.enableCloudSync) {
        // Only show error if user wanted cloud sync
        throw Exception('Failed to submit onboarding data: $e');
      } else {
        // Otherwise just save locally and continue
        await saveOnboardingLocally(onboarding);
        return {'success': true, 'local_only': true};
      }
    }
  }
  
  // Clear onboarding data (for testing or reset)
  Future<void> clearOnboardingData() async {
    await _onboardingBox.delete('current_onboarding');
  }
} 