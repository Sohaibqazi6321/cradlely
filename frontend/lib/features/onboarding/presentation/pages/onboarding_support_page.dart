import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Support information page for the onboarding flow (Step 4)
class OnboardingSupportPage extends ConsumerStatefulWidget {
  const OnboardingSupportPage({super.key});

  @override
  ConsumerState<OnboardingSupportPage> createState() => _OnboardingSupportPageState();
}

class _OnboardingSupportPageState extends ConsumerState<OnboardingSupportPage> {
  String _livingSetup = 'With Partner';
  bool _multipleBirth = false;
  int _numberOfBabies = 1;
  String _workStatus = 'Stay at Home';

  // Available options
  final List<String> _livingOptions = [
    'Alone',
    'With Partner',
    'With Family',
    'With Roommates',
  ];
  
  final List<String> _workOptions = [
    'Stay at Home',
    'Remote Work',
    'Part-time',
    'Full-time',
    'On Leave',
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  void _loadSavedData() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final support = onboardingBox.get('support');
    
    if (support != null) {
      setState(() {
        _livingSetup = support['livingSetup'] ?? 'With Partner';
        _multipleBirth = support['multipleBirth'] ?? false;
        _numberOfBabies = support['numberOfBabies'] ?? 1;
        _workStatus = support['workStatus'] ?? 'Stay at Home';
      });
    }
  }

  void _saveData() {
    // Save data to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('support', {
      'livingSetup': _livingSetup,
      'multipleBirth': _multipleBirth,
      'numberOfBabies': _numberOfBabies,
      'workStatus': _workStatus,
    });

    // Update onboarding state
    ref.read(onboardingProvider.notifier).updateSupport(
      livingSetup: _livingSetup,
      multipleBirth: _multipleBirth,
      numberOfBabies: _numberOfBabies,
      workStatus: _workStatus,
    );

    // Navigate to next page
    context.go(AppRoutes.onboardingGoals);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Structure'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.onboardingMedical),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 3 / 6, // Step 3 of 6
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
                      'Your Support System',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tell us about your living situation and work status to help us tailor your recovery plan.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    
                    // Living setup
                    Text(
                      'Living Situation',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _livingOptions.map((option) {
                        return _buildSelectionChip(
                          context,
                          label: option,
                          isSelected: _livingSetup == option,
                          onTap: () => setState(() => _livingSetup = option),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Multiple birth
                    Text(
                      'Multiple Birth',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Did you have twins, triplets, or more?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildSelectionTile(
                            context,
                            isSelected: _multipleBirth,
                            title: 'Yes',
                            onTap: () => setState(() => _multipleBirth = true),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildSelectionTile(
                            context,
                            isSelected: !_multipleBirth,
                            title: 'No',
                            onTap: () => setState(() => _multipleBirth = false),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Number of babies (only show if multiple birth is true)
                    if (_multipleBirth) ...[
                      Text(
                        'Number of Babies',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: _numberOfBabies > 2
                                ? () => setState(() => _numberOfBabies--)
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.surface,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              _numberOfBabies.toString(),
                              style: theme.textTheme.titleLarge,
                            ),
                          ),
                          IconButton(
                            onPressed: _numberOfBabies < 5
                                ? () => setState(() => _numberOfBabies++)
                                : null,
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                    ],
                    
                    // Work status
                    Text(
                      'Work Status',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _workOptions.map((option) {
                        return _buildSelectionChip(
                          context,
                          label: option,
                          isSelected: _workStatus == option,
                          onTap: () => setState(() => _workStatus = option),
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
                      onPressed: () => context.go(AppRoutes.onboardingMedical),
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

  Widget _buildSelectionTile(
    BuildContext context, {
    required bool isSelected,
    required String title,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.1) 
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected 
                ? theme.colorScheme.primary 
                : theme.colorScheme.surface,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isSelected) ...[
              Icon(
                Icons.check_circle,
                color: theme.colorScheme.primary,
                size: 20,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              title,
              style: TextStyle(
                color: isSelected 
                    ? theme.colorScheme.primary 
                    : theme.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
