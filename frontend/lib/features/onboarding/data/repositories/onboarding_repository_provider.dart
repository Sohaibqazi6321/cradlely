import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:cradlely/core/network/dio_provider.dart';

final onboardingRepositoryProvider = Provider<OnboardingRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return OnboardingRepository(dio: dio);
}); 