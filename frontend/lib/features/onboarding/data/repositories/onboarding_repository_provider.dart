import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:cradlely/main.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  final dio = ref.watch(dioProvider);
  final onboardingBox = ref.watch(onboardingBoxProvider);
  
  return OnboardingRepository(
    dio: dio,
    onboardingBox: onboardingBox,
  );
}); 