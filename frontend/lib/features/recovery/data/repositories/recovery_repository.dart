import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:cradlely/core/constants/app_constants.dart';
import 'package:cradlely/features/recovery/domain/models/recovery_model.dart';

class RecoveryRepository {
  final Dio _dio;
  final Box<RecoveryPlanModel> _recoveryPlanBox;
  final Box<DailyActivityModel> _activitiesBox;
  final Box<DailyCheckInModel> _checkInsBox;
  final Box<ContentItemModel> _contentBox;
  
  RecoveryRepository({
    required Dio dio,
    required Box<RecoveryPlanModel> recoveryPlanBox,
    required Box<DailyActivityModel> activitiesBox,
    required Box<DailyCheckInModel> checkInsBox,
    required Box<ContentItemModel> contentBox,
  })  : _dio = dio,
        _recoveryPlanBox = recoveryPlanBox,
        _activitiesBox = activitiesBox,
        _checkInsBox = checkInsBox,
        _contentBox = contentBox;
  
  // Get recovery plan
  Future<RecoveryPlanModel> getRecoveryPlan(String userId, {bool forceRefresh = false}) async {
    try {
      // If we have a cached plan and don't need to refresh, return it
      final cachedPlan = _recoveryPlanBox.get('recovery_plan');
      if (cachedPlan != null && !forceRefresh) {
        return cachedPlan;
      }
      
      // Otherwise fetch from API
      final response = await _dio.get(
        '${AppConstants.apiBaseUrl}/api/v1/recovery/plan',
        queryParameters: {'user_id': userId},
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        // Create model from response
        final recoveryPlan = RecoveryPlanModel(
          userId: data['user_id'],
          currentPhase: data['current_phase'],
          weeksPostpartum: data['weeks_postpartum'],
          daysPostpartum: data['days_postpartum'],
          dailyActivities: _convertToStringListMap(data['daily_activities']),
          recommendedContent: List<String>.from(data['recommended_content']),
          customRecommendations: List<String>.from(data['custom_recommendations']),
          alertFlags: List<String>.from(data['alert_flags']),
          pace: data['pace'],
          nextMilestone: data['next_milestone'],
        );
        
        // Cache the plan
        await _recoveryPlanBox.put('recovery_plan', recoveryPlan);
        
        return recoveryPlan;
      } else {
        throw Exception('Failed to get recovery plan: ${response.statusCode}');
      }
    } catch (e) {
      // If we have a cached plan, return it as fallback
      final cachedPlan = _recoveryPlanBox.get('recovery_plan');
      if (cachedPlan != null) {
        return cachedPlan;
      }
      
      throw Exception('Failed to get recovery plan: $e');
    }
  }
  
  // Helper method to convert Map<String, dynamic> to Map<String, List<String>>
  Map<String, List<String>> _convertToStringListMap(Map<String, dynamic> input) {
    final result = <String, List<String>>{};
    input.forEach((key, value) {
      if (value is List) {
        result[key] = List<String>.from(value);
      }
    });
    return result;
  }
  
  // Get activities for a specific day
  Future<List<DailyActivityModel>> getDailyActivities(String userId, {String? day}) async {
    try {
      // Construct query parameters
      final queryParams = <String, dynamic>{
        'user_id': userId,
      };
      
      if (day != null) {
        queryParams['day'] = day;
      }
      
      final response = await _dio.get(
        '${AppConstants.apiBaseUrl}/api/v1/recovery/activities',
        queryParameters: queryParams,
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        
        // Convert to models
        final activities = data.map((item) => DailyActivityModel(
          id: item['id'],
          title: item['title'],
          description: item['description'],
          activityType: item['activity_type'],
          durationMinutes: item['duration_minutes'],
          timeOfDay: item['time_of_day'],
          repetitions: item['repetitions'],
          videoUrl: item['video_url'],
          imageUrl: item['image_url'],
        )).toList();
        
        // Cache activities
        for (final activity in activities) {
          await _activitiesBox.put(activity.id, activity);
        }
        
        return activities;
      } else {
        throw Exception('Failed to get activities: ${response.statusCode}');
      }
    } catch (e) {
      // Try to return cached activities if available
      if (day != null) {
        // Can't return day-specific activities from cache easily
        throw Exception('Failed to get activities for $day: $e');
      } else {
        final cachedActivities = _activitiesBox.values.toList();
        if (cachedActivities.isNotEmpty) {
          return cachedActivities;
        }
      }
      
      throw Exception('Failed to get activities: $e');
    }
  }
  
  // Submit daily check-in
  Future<Map<String, dynamic>> submitDailyCheckIn(DailyCheckInModel checkIn) async {
    try {
      final response = await _dio.post(
        '${AppConstants.apiBaseUrl}/api/v1/recovery/check-in',
        data: checkIn.toJson(),
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;
        
        // Cache check-in locally
        await _checkInsBox.put(checkIn.id, checkIn);
        
        // Update activity completion status
        for (final activityId in checkIn.completedActivities) {
          final activity = _activitiesBox.get(activityId);
          if (activity != null) {
            final updatedActivity = activity.copyWith(isCompleted: true);
            await _activitiesBox.put(activityId, updatedActivity);
          }
        }
        
        return responseData;
      } else {
        throw Exception('Failed to submit check-in: ${response.statusCode}');
      }
    } catch (e) {
      // Cache check-in locally anyway
      await _checkInsBox.put(checkIn.id, checkIn);
      
      // Also update activity completion
      for (final activityId in checkIn.completedActivities) {
        final activity = _activitiesBox.get(activityId);
        if (activity != null) {
          final updatedActivity = activity.copyWith(isCompleted: true);
          await _activitiesBox.put(activityId, updatedActivity);
        }
      }
      
      // Still throw exception if cloud sync is enabled
      if (true) { // TODO: Check if cloud sync is enabled from user preferences
        throw Exception('Failed to submit check-in to server: $e');
      } else {
        return {'success': true, 'local_only': true};
      }
    }
  }
  
  // Get recommended content
  Future<List<ContentItemModel>> getRecommendedContent(String userId, {int limit = 10}) async {
    try {
      final response = await _dio.get(
        '${AppConstants.apiBaseUrl}/api/v1/recovery/content',
        queryParameters: {
          'user_id': userId,
          'limit': limit,
        },
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        
        // Convert to models
        final contentItems = data.map((item) => ContentItemModel(
          id: item['id'],
          title: item['title'],
          description: item['description'],
          contentType: item['content_type'],
          url: item['url'],
          thumbnailUrl: item['thumbnail_url'],
          durationMinutes: item['duration_minutes'],
          expertReviewed: item['expert_reviewed'] ?? false,
        )).toList();
        
        // Cache content items
        for (final item in contentItems) {
          await _contentBox.put(item.id, item);
        }
        
        return contentItems;
      } else {
        throw Exception('Failed to get content: ${response.statusCode}');
      }
    } catch (e) {
      // Try to return cached content if available
      final cachedContent = _contentBox.values.toList();
      if (cachedContent.isNotEmpty) {
        return cachedContent.take(limit).toList();
      }
      
      throw Exception('Failed to get content: $e');
    }
  }
  
  // Get today's activities
  List<DailyActivityModel> getTodayActivities() {
    final recoveryPlan = _recoveryPlanBox.get('recovery_plan');
    if (recoveryPlan == null) {
      return [];
    }
    
    // Get current day of week
    final now = DateTime.now();
    final dayOfWeek = _getDayOfWeek(now.weekday);
    
    // Get activity IDs for today
    final activityIds = recoveryPlan.dailyActivities[dayOfWeek] ?? [];
    
    // Get activity objects
    final activities = <DailyActivityModel>[];
    for (final id in activityIds) {
      final activity = _activitiesBox.get(id);
      if (activity != null) {
        activities.add(activity);
      }
    }
    
    return activities;
  }
  
  // Helper method to convert weekday number to string
  String _getDayOfWeek(int weekday) {
    switch (weekday) {
      case 1: return 'monday';
      case 2: return 'tuesday';
      case 3: return 'wednesday';
      case 4: return 'thursday';
      case 5: return 'friday';
      case 6: return 'saturday';
      case 7: return 'sunday';
      default: return 'monday';
    }
  }
  
  // Clear all recovery data (for testing or reset)
  Future<void> clearRecoveryData() async {
    await _recoveryPlanBox.clear();
    await _activitiesBox.clear();
    await _checkInsBox.clear();
    await _contentBox.clear();
  }
} 