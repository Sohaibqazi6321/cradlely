import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';

/// Summary page for the onboarding flow (Final step)
class OnboardingSummaryPage extends ConsumerWidget {
  const OnboardingSummaryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final onboardingState = ref.watch(onboardingProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Plan'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 1.0, // Completed
              backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
            ),
            
            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Success message
                    Center(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_circle_outline,
                              color: theme.colorScheme.primary,
                              size: 48,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'All Set!',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Your personalized recovery plan is ready',
                            style: theme.textTheme.bodyLarge,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    
                    // Plan summary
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
                            'Your Recovery Plan',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Baby age
                          if (onboardingState.babyDob != null) ...[
                            _buildInfoRow(
                              context,
                              icon: Icons.child_care_outlined,
                              title: 'Baby Age',
                              value: _calculateBabyAge(onboardingState.babyDob!),
                            ),
                            const SizedBox(height: 16),
                          ],
                          
                          // Delivery type
                          if (onboardingState.deliveryType != null) ...[
                            _buildInfoRow(
                              context,
                              icon: Icons.medical_services_outlined,
                              title: 'Delivery Type',
                              value: onboardingState.deliveryType!,
                            ),
                            const SizedBox(height: 16),
                          ],
                          
                          // Recovery focus
                          _buildInfoRow(
                            context,
                            icon: Icons.healing_outlined,
                            title: 'Recovery Focus',
                            value: onboardingState.recoveryGoals != null && onboardingState.recoveryGoals!.isNotEmpty
                                ? onboardingState.recoveryGoals!.first
                                : 'General Recovery',
                          ),
                          const SizedBox(height: 16),
                          
                          // Emotional focus
                          _buildInfoRow(
                            context,
                            icon: Icons.favorite_outline,
                            title: 'Emotional Focus',
                            value: onboardingState.emotionalGoals != null && onboardingState.emotionalGoals!.isNotEmpty
                                ? onboardingState.emotionalGoals!.first
                                : 'General Wellness',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // What to expect
                    Text(
                      'What to Expect',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildExpectationItem(
                      context,
                      icon: Icons.calendar_today_outlined,
                      title: 'Daily Check-ins',
                      description: 'Track your mood, symptoms, and recovery progress.',
                    ),
                    const SizedBox(height: 12),
                    _buildExpectationItem(
                      context,
                      icon: Icons.water_drop_outlined,
                      title: 'Hydration Tracking',
                      description: 'Monitor your daily water intake for optimal recovery.',
                    ),
                    const SizedBox(height: 12),
                    _buildExpectationItem(
                      context,
                      icon: Icons.fitness_center_outlined,
                      title: 'Guided Exercises',
                      description: 'Safe, gentle exercises tailored to your recovery stage.',
                    ),
                    const SizedBox(height: 12),
                    _buildExpectationItem(
                      context,
                      icon: Icons.tips_and_updates_outlined,
                      title: 'Weekly Insights',
                      description: 'Personalized tips and progress tracking.',
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            
            // Bottom button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go(AppRoutes.recoveryDashboard),
                  child: const Text('Go to Dashboard'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _calculateBabyAge(DateTime babyDob) {
    final now = DateTime.now();
    final difference = now.difference(babyDob);
    
    final days = difference.inDays;
    
    if (days < 7) {
      return '$days day${days == 1 ? '' : 's'} old';
    } else if (days < 30) {
      final weeks = (days / 7).floor();
      return '$weeks week${weeks == 1 ? '' : 's'} old';
    } else if (days < 365) {
      final months = (days / 30).floor();
      return '$months month${months == 1 ? '' : 's'} old';
    } else {
      final years = (days / 365).floor();
      final remainingMonths = ((days % 365) / 30).floor();
      
      if (remainingMonths == 0) {
        return '$years year${years == 1 ? '' : 's'} old';
      } else {
        return '$years year${years == 1 ? '' : 's'}, $remainingMonths month${remainingMonths == 1 ? '' : 's'} old';
      }
    }
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    final theme = Theme.of(context);
    
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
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
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
              Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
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
          padding: const EdgeInsets.all(10),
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
