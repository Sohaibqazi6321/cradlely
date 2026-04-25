import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/core/theme/app_theme.dart';

/// The welcome page for the onboarding flow
class OnboardingWelcomePage extends ConsumerWidget {
  const OnboardingWelcomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              
              // App logo and welcome text
              Center(
                child: Icon(
                  Icons.spa_outlined,
                  size: 80,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Welcome to Cradlely',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Your personalized postpartum wellness journey starts here.',
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              
              // What to expect section
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What to expect:',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildExpectationItem(
                      context,
                      icon: Icons.person_outline,
                      title: 'Personalized Experience',
                      description: 'We\'ll ask a few questions to tailor your recovery journey.',
                    ),
                    const SizedBox(height: 12),
                    _buildExpectationItem(
                      context,
                      icon: Icons.healing_outlined,
                      title: 'Recovery Plan',
                      description: 'Get a customized plan based on your delivery type and needs.',
                    ),
                    const SizedBox(height: 12),
                    _buildExpectationItem(
                      context,
                      icon: Icons.track_changes_outlined,
                      title: 'Daily Tracking',
                      description: 'Monitor your mood, symptoms, and recovery progress.',
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              // Get started button
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.onboardingDemographics),
                child: const Text('Let\'s Begin'),
              ),
              const SizedBox(height: 16),
              
              // Skip for now
              TextButton(
                onPressed: () => context.go(AppRoutes.recoveryDashboard),
                child: const Text('Skip for now'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpectationItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    final theme = Theme.of(context);
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: theme.colorScheme.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
