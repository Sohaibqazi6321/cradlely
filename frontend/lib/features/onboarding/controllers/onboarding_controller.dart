import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:cradlely/features/onboarding/data/repositories/onboarding_repository_provider.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_model.dart';
import 'package:uuid/uuid.dart';

// Onboarding form state
class OnboardingState {
  final int currentStep;
  final OnboardingModel? data;
  final bool isLoading;
  final String? error;

  OnboardingState({
    this.currentStep = 0,
    this.data,
    this.isLoading = false,
    this.error,
  });

  OnboardingState copyWith({
    int? currentStep,
    OnboardingModel? data,
    bool? isLoading,
    String? error,
  }) {
    return OnboardingState(
      currentStep: currentStep ?? this.currentStep,
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class OnboardingController extends StateNotifier<OnboardingState> {
  final OnboardingRepository _repository;
  
  OnboardingController(this._repository) : super(OnboardingState());
  
  // Initialize with default values or from storage
  Future<void> initialize() async {
    final savedData = _repository.getOnboardingLocally();
    if (savedData != null) {
      state = state.copyWith(data: savedData);
    }
  }
  
  // Update form data (called when user fills form fields)
  void updateFormData(OnboardingModel data) {
    state = state.copyWith(data: data);
  }
  
  // Submit onboarding data
  Future<bool> submitOnboarding() async {
    if (state.data == null) {
      state = state.copyWith(error: 'No onboarding data to submit');
      return false;
    }
    
    try {
      state = state.copyWith(isLoading: true, error: null);
      
      // Generate a temporary ID if needed
      final data = state.data!.id == null 
          ? state.data!.copyWith(id: const Uuid().v4()) 
          : state.data!;
      
      // Submit to API (if cloud sync enabled) or just save locally
      final result = await _repository.submitOnboarding(data);
      
      // Update state with success
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }
  
  // Save data locally without submitting to API
  Future<void> saveLocally() async {
    if (state.data != null) {
      await _repository.saveOnboardingLocally(state.data!);
    }
  }
  
  // Clear all onboarding data (for testing)
  Future<void> clearData() async {
    await _repository.clearOnboardingData();
    state = OnboardingState();
  }

  void nextStep() {
    if (state.currentStep < 5) {  // 6 steps total (0-5)
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void updateOnboardingData(OnboardingModel data) {
    state = state.copyWith(data: data);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  Future<void> saveOnboardingData() async {
    try {
      state = state.copyWith(isLoading: true, error: null);
      // TODO: Save to Hive and/or backend
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to save onboarding data: $e',
      );
    }
  }
}

// Create the provider
final onboardingControllerProvider = StateNotifierProvider<OnboardingController, OnboardingState>((ref) {
  final repository = ref.watch(onboardingRepositoryProvider);
  return OnboardingController(repository);
}); 