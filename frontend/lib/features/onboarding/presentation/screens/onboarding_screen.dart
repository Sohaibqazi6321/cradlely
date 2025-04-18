import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/controllers/onboarding_controller.dart';
import 'package:cradlely/features/onboarding/presentation/widgets/step_indicator.dart';
import 'package:cradlely/features/onboarding/presentation/steps/welcome_step.dart';
import 'package:cradlely/features/onboarding/presentation/steps/demographics_step.dart';
import 'package:cradlely/features/onboarding/presentation/steps/medical_step.dart';
import 'package:cradlely/features/onboarding/presentation/steps/living_support_step.dart';
import 'package:cradlely/features/onboarding/presentation/steps/goals_step.dart';
import 'package:cradlely/features/onboarding/presentation/steps/preferences_step.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);

    // List of step widgets
    final steps = [
      const WelcomeStep(),
      const DemographicsStep(),
      const MedicalStep(),
      const LivingSupportStep(),
      const GoalsStep(),
      const PreferencesStep(),
    ];

    // Step titles for the progress indicator
    final stepTitles = [
      'Welcome',
      'About You',
      'Medical',
      'Support',
      'Goals',
      'Settings',
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: StepIndicator(
                currentStep: state.currentStep,
                totalSteps: steps.length,
                titles: stepTitles,
              ),
            ),
            
            // Main content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: steps[state.currentStep],
                ),
              ),
            ),
            
            // Navigation buttons
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button (hidden on first step)
                  if (state.currentStep > 0)
                    TextButton(
                      onPressed: controller.previousStep,
                      child: const Text('Back'),
                    )
                  else
                    const SizedBox(width: 80), // Placeholder for spacing
                    
                  // Next/Finish button
                  ElevatedButton(
                    onPressed: state.currentStep < steps.length - 1
                        ? controller.nextStep
                        : () {
                            // Handle onboarding completion
                            controller.saveOnboardingData();
                          },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(120, 48),
                    ),
                    child: Text(
                      state.currentStep < steps.length - 1 ? 'Next' : 'Finish',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 