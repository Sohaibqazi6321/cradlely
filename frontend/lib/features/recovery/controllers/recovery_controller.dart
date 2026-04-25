import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/recovery/data/repositories/recovery_repository_provider.dart';
import 'package:cradlely/features/recovery/data/repositories/recovery_repository.dart';
import 'package:cradlely/features/recovery/domain/models/recovery_model.dart';
import 'package:uuid/uuid.dart';

// Recovery dashboard state
class RecoveryDashboardState {
  final bool isLoading;
  final String? error;
  final RecoveryPlanModel? recoveryPlan;
  final List<DailyActivityModel> todayActivities;
  final List<ContentItemModel> recommendedContent;
  
  const RecoveryDashboardState({
    this.isLoading = false,
    this.error,
    this.recoveryPlan,
    this.todayActivities = const [],
    this.recommendedContent = const [],
  });
  
  RecoveryDashboardState copyWith({
    bool? isLoading,
    String? error,
    RecoveryPlanModel? recoveryPlan,
    List<DailyActivityModel>? todayActivities,
    List<ContentItemModel>? recommendedContent,
  }) {
    return RecoveryDashboardState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      recoveryPlan: recoveryPlan ?? this.recoveryPlan,
      todayActivities: todayActivities ?? this.todayActivities,
      recommendedContent: recommendedContent ?? this.recommendedContent,
    );
  }
}

class RecoveryController extends StateNotifier<RecoveryDashboardState> {
  final RecoveryRepository _repository;
  
  RecoveryController(this._repository) : super(const RecoveryDashboardState());
  
  // Load recovery dashboard data
  Future<void> loadDashboard(String userId) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      // Get recovery plan
      final recoveryPlan = await _repository.getRecoveryPlan(userId);
      
      // Get today's activities
      final todayActivities = await _repository.getDailyActivities(
        userId, 
        day: _getDayOfWeek(DateTime.now().weekday),
      );
      
      // Get recommended content
      final recommendedContent = await _repository.getRecommendedContent(userId);
      
      // Update state with loaded data
      state = state.copyWith(
        isLoading: false,
        recoveryPlan: recoveryPlan,
        todayActivities: todayActivities,
        recommendedContent: recommendedContent,
      );
    } catch (e) {
      // Try loading from cache if network fails
      try {
        final cachedTodayActivities = _repository.getTodayActivities();
        
        state = state.copyWith(
          isLoading: false,
          error: 'Could not load latest data: ${e.toString()}',
          todayActivities: cachedTodayActivities,
        );
      } catch (_) {
        state = state.copyWith(
          isLoading: false,
          error: 'Could not load dashboard: ${e.toString()}',
        );
      }
    }
  }
  
  // Helper method to get day of week string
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
  
  // Submit daily check-in
  Future<bool> submitDailyCheckIn({
    required String userId,
    required DateTime date,
    required String mood,
    required String energy,
    required String pain,
    List<String>? painLocations,
    required String sleepQuality,
    required double sleepHours,
    required List<String> symptoms,
    String? notes,
    required int hydrationGlasses,
    required List<String> completedActivities,
    int? stepCount,
    double? heartRateVariability,
  }) async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      final checkIn = DailyCheckInModel(
        id: const Uuid().v4(),
        userId: userId,
        date: date,
        mood: mood,
        energy: energy,
        pain: pain,
        painLocations: painLocations,
        sleepQuality: sleepQuality,
        sleepHours: sleepHours,
        symptoms: symptoms,
        notes: notes,
        hydrationGlasses: hydrationGlasses,
        completedActivities: completedActivities,
        stepCount: stepCount,
        heartRateVariability: heartRateVariability,
      );
      
      await _repository.submitDailyCheckIn(checkIn);
      
      // Refresh dashboard
      await loadDashboard(userId);
      
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
  
  // Complete an activity
  Future<void> completeActivity(String userId, String activityId) async {
    // Find the activity
    final activities = List<DailyActivityModel>.from(state.todayActivities);
    final activityIndex = activities.indexWhere((activity) => activity.id == activityId);
    
    if (activityIndex != -1) {
      // Mark it as completed locally
      final updatedActivity = activities[activityIndex].copyWith(isCompleted: true);
      activities[activityIndex] = updatedActivity;
      
      // Update state immediately for responsive UI
      state = state.copyWith(todayActivities: activities);
      
      // We'll handle syncing with the database when the user submits their daily check-in
    }
  }
  
  // Refresh dashboard data
  Future<void> refreshDashboard(String userId) async {
    await loadDashboard(userId);
  }
}

// Create the provider
final recoveryControllerProvider = StateNotifierProvider<RecoveryController, RecoveryDashboardState>((ref) {
  final repository = ref.watch(recoveryRepositoryProvider);
  return RecoveryController(repository);
}); 