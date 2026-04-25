import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Goals page for the onboarding flow (Step 5)
class OnboardingGoalsPage extends ConsumerStatefulWidget {
  const OnboardingGoalsPage({super.key});

  @override
  ConsumerState<OnboardingGoalsPage> createState() => _OnboardingGoalsPageState();
}

class _OnboardingGoalsPageState extends ConsumerState<OnboardingGoalsPage> {
  List<String> _emotionalGoals = [];
  List<String> _recoveryGoals = [];
  String _preferredTone = 'Gentle';
  String _contentPreference = 'Mixed';

  // Available options
  final List<String> _emotionalGoalOptions = [
    'Reduce Stress',
    'Manage Anxiety',
    'Improve Sleep',
    'Boost Mood',
    'Build Confidence',
    'Connect with Baby',
    'Strengthen Relationship',
  ];
  
  final List<String> _recoveryGoalOptions = [
    'Physical Healing',
    'Pain Management',
    'Regain Strength',
    'Nutrition',
    'Breastfeeding Support',
    'Pelvic Floor Recovery',
    'Return to Exercise',
  ];
  
  final List<String> _toneOptions = [
    'Gentle',
    'Motivational',
    'Direct',
    'Informative',
  ];
  
  final List<String> _contentOptions = [
    'Short Reads',
    'Videos',
    'Audio',
    'Mixed',
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  void _loadSavedData() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final goals = onboardingBox.get('goals');
    
    if (goals != null) {
      setState(() {
        _emotionalGoals = List<String>.from(goals['emotionalGoals'] ?? []);
        _recoveryGoals = List<String>.from(goals['recoveryGoals'] ?? []);
        _preferredTone = goals['preferredTone'] ?? 'Gentle';
        _contentPreference = goals['contentPreference'] ?? 'Mixed';
      });
    }
  }

  void _saveData() {
    // Validate data
    if (_emotionalGoals.isEmpty || _recoveryGoals.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one goal from each category')),
      );
      return;
    }

    // Save data to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('goals', {
      'emotionalGoals': _emotionalGoals,
      'recoveryGoals': _recoveryGoals,
      'preferredTone': _preferredTone,
      'contentPreference': _contentPreference,
    });

    // Update onboarding state
    ref.read(onboardingProvider.notifier).updateGoals(
      emotionalGoals: _emotionalGoals,
      recoveryGoals: _recoveryGoals,
      preferredTone: _preferredTone,
      contentPreference: _contentPreference,
    );

    // Navigate to next page
    context.go(AppRoutes.onboardingPreferences);
  }

  void _toggleEmotionalGoal(String goal) {
    setState(() {
      if (_emotionalGoals.contains(goal)) {
        _emotionalGoals.remove(goal);
      } else {
        _emotionalGoals.add(goal);
      }
    });
  }

  void _toggleRecoveryGoal(String goal) {
    setState(() {
      if (_recoveryGoals.contains(goal)) {
        _recoveryGoals.remove(goal);
      } else {
        _recoveryGoals.add(goal);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Goals'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.onboardingSupport),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 4 / 6, // Step 4 of 6
              backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
            ),
            
            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Wellness Goals',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select the goals that are most important to you in your postpartum journey.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    
                    // Emotional goals
                    Text(
                      'Emotional Wellness Goals',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select all that apply',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _emotionalGoalOptions.map((goal) {
                        return _buildSelectionChip(
                          context,
                          label: goal,
                          isSelected: _emotionalGoals.contains(goal),
                          onTap: () => _toggleEmotionalGoal(goal),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Recovery goals
                    Text(
                      'Physical Recovery Goals',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Select all that apply',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _recoveryGoalOptions.map((goal) {
                        return _buildSelectionChip(
                          context,
                          label: goal,
                          isSelected: _recoveryGoals.contains(goal),
                          onTap: () => _toggleRecoveryGoal(goal),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Preferred tone
                    Text(
                      'Preferred Communication Tone',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How would you like us to communicate with you?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _toneOptions.map((tone) {
                        return _buildSelectionChip(
                          context,
                          label: tone,
                          isSelected: _preferredTone == tone,
                          onTap: () => setState(() => _preferredTone = tone),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Content preference
                    Text(
                      'Content Format Preference',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How do you prefer to consume content?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _contentOptions.map((content) {
                        return _buildSelectionChip(
                          context,
                          label: content,
                          isSelected: _contentPreference == content,
                          onTap: () => setState(() => _contentPreference = content),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 48),
                  ],
                ),
              ),
            ),
            
            // Bottom navigation
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.go(AppRoutes.onboardingSupport),
                      child: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveData,
                      child: const Text('Next'),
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

  Widget _buildSelectionChip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected 
              ? theme.colorScheme.primary 
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected 
                ? theme.colorScheme.primary 
                : theme.colorScheme.primary.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected 
                ? theme.colorScheme.onPrimary 
                : theme.colorScheme.onSurface,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
