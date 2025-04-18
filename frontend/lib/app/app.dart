import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/data/repositories/onboarding_repository_provider.dart';
import 'package:cradlely/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:cradlely/features/recovery/presentation/pages/recovery_page.dart';

// Provider to check if onboarding is completed
final isOnboardingCompletedProvider = Provider<bool>((ref) {
  final onboardingRepository = ref.watch(onboardingRepositoryProvider);
  return onboardingRepository.isOnboardingCompleted();
});

// User ID provider for the current user
final userIdProvider = Provider<String?>((ref) {
  final onboardingRepository = ref.watch(onboardingRepositoryProvider);
  final onboarding = onboardingRepository.getOnboardingLocally();
  return onboarding?.id;
});

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    super.initState();
    // Any app initialization can go here
  }
  
  @override
  Widget build(BuildContext context) {
    final isOnboardingCompleted = ref.watch(isOnboardingCompletedProvider);
    
    return MaterialApp(
      title: 'Cradlely',
      theme: Theme.of(context),
      home: isOnboardingCompleted ? const RecoveryPage() : const OnboardingPage(),
    );
  }
} 