import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_state.dart';
import 'package:cradlely/main.dart';

/// Provider for the onboarding state
final onboardingProvider = StateNotifierProvider<OnboardingNotifier, OnboardingState>((ref) {
  return OnboardingNotifier();
});

/// Notifier for the onboarding state
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier() : super(OnboardingState.initial());

  /// Updates the demographics information
  void updateDemographics({
    required String name,
    required int age,
    required DateTime babyDob,
    required String timezone,
    required bool hasPartner,
  }) {
    state = state.copyWith(
      name: name,
      age: age,
      babyDob: babyDob,
      timezone: timezone,
      hasPartner: hasPartner,
    );
  }

  /// Updates the medical information
  void updateMedical({
    required String deliveryType,
    required List<String> complications,
    required int painLevel,
    required int sleepQuality,
    required List<String> preExistingConditions,
  }) {
    state = state.copyWith(
      deliveryType: deliveryType,
      complications: complications,
      painLevel: painLevel,
      sleepQuality: sleepQuality,
      preExistingConditions: preExistingConditions,
    );
  }

  /// Updates the support information
  void updateSupport({
    required String livingSetup,
    required bool multipleBirth,
    required int numberOfBabies,
    required String workStatus,
  }) {
    state = state.copyWith(
      livingSetup: livingSetup,
      multipleBirth: multipleBirth,
      numberOfBabies: numberOfBabies,
      workStatus: workStatus,
    );
  }

  /// Updates the goals information
  void updateGoals({
    required List<String> emotionalGoals,
    required List<String> recoveryGoals,
    required String preferredTone,
    required String contentPreference,
  }) {
    state = state.copyWith(
      emotionalGoals: emotionalGoals,
      recoveryGoals: recoveryGoals,
      preferredTone: preferredTone,
      contentPreference: contentPreference,
    );
  }

  /// Updates the preferences information
  void updatePreferences({
    required bool enableWearableSync,
    required bool enableCloudSync,
    required String notificationFrequency,
    required DateTime? dndStartTime,
    required DateTime? dndEndTime,
  }) {
    state = state.copyWith(
      enableWearableSync: enableWearableSync,
      enableCloudSync: enableCloudSync,
      notificationFrequency: notificationFrequency,
      dndStartTime: dndStartTime,
      dndEndTime: dndEndTime,
    );
  }

  /// Completes the onboarding process
  Future<void> completeOnboarding() async {
    // Save the completed flag to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('completed', true);
    
    // Save the full onboarding data to Hive
    onboardingBox.put('data', state.toMap());
    
    // Mark as completed in the state
    state = state.copyWith(isCompleted: true);
  }

  /// Loads the onboarding state from Hive
  void loadFromStorage() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final data = onboardingBox.get('data');
    
    if (data != null) {
      state = OnboardingState.fromMap(data);
    }
  }
}
