import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Medical information page for the onboarding flow (Step 3)
class OnboardingMedicalPage extends ConsumerStatefulWidget {
  const OnboardingMedicalPage({super.key});

  @override
  ConsumerState<OnboardingMedicalPage> createState() => _OnboardingMedicalPageState();
}

class _OnboardingMedicalPageState extends ConsumerState<OnboardingMedicalPage> {
  String _deliveryType = 'Vaginal';
  List<String> _complications = [];
  int _painLevel = 5;
  int _sleepQuality = 5;
  List<String> _preExistingConditions = [];

  // Available options
  final List<String> _deliveryTypes = ['Vaginal', 'C-Section', 'VBAC'];
  final List<String> _complicationOptions = [
    'Tearing/Episiotomy',
    'Hemorrhage',
    'Infection',
    'Preeclampsia',
    'Gestational Diabetes',
    'Prolonged Labor',
    'None',
  ];
  final List<String> _conditionOptions = [
    'PCOS',
    'Endometriosis',
    'Thyroid Issues',
    'Depression',
    'Anxiety',
    'Diabetes',
    'Hypertension',
    'None',
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  void _loadSavedData() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final medical = onboardingBox.get('medical');
    
    if (medical != null) {
      setState(() {
        _deliveryType = medical['deliveryType'] ?? 'Vaginal';
        _complications = List<String>.from(medical['complications'] ?? []);
        _painLevel = medical['painLevel'] ?? 5;
        _sleepQuality = medical['sleepQuality'] ?? 5;
        _preExistingConditions = List<String>.from(medical['preExistingConditions'] ?? []);
      });
    }
  }

  void _saveData() {
    // Validate data
    if (_deliveryType.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your delivery type')),
      );
      return;
    }

    // Save data to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('medical', {
      'deliveryType': _deliveryType,
      'complications': _complications,
      'painLevel': _painLevel,
      'sleepQuality': _sleepQuality,
      'preExistingConditions': _preExistingConditions,
    });

    // Update onboarding state
    ref.read(onboardingProvider.notifier).updateMedical(
      deliveryType: _deliveryType,
      complications: _complications,
      painLevel: _painLevel,
      sleepQuality: _sleepQuality,
      preExistingConditions: _preExistingConditions,
    );

    // Navigate to next page
    context.go(AppRoutes.onboardingSupport);
  }

  void _toggleComplication(String complication) {
    setState(() {
      if (complication == 'None') {
        if (_complications.contains('None')) {
          _complications.remove('None');
        } else {
          _complications.clear();
          _complications.add('None');
        }
      } else {
        if (_complications.contains(complication)) {
          _complications.remove(complication);
        } else {
          _complications.remove('None'); // Remove 'None' if it exists
          _complications.add(complication);
        }
      }
    });
  }

  void _toggleCondition(String condition) {
    setState(() {
      if (condition == 'None') {
        if (_preExistingConditions.contains('None')) {
          _preExistingConditions.remove('None');
        } else {
          _preExistingConditions.clear();
          _preExistingConditions.add('None');
        }
      } else {
        if (_preExistingConditions.contains(condition)) {
          _preExistingConditions.remove(condition);
        } else {
          _preExistingConditions.remove('None'); // Remove 'None' if it exists
          _preExistingConditions.add(condition);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Information'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.onboardingDemographics),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 2 / 6, // Step 2 of 6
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
                      'Your Delivery & Health',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This helps us customize your recovery plan based on your specific needs.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    
                    // Delivery type
                    Text(
                      'Delivery Type',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _deliveryTypes.map((type) {
                        return _buildSelectionChip(
                          context,
                          label: type,
                          isSelected: _deliveryType == type,
                          onTap: () => setState(() => _deliveryType = type),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Complications
                    Text(
                      'Complications (if any)',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _complicationOptions.map((complication) {
                        return _buildSelectionChip(
                          context,
                          label: complication,
                          isSelected: _complications.contains(complication),
                          onTap: () => _toggleComplication(complication),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Pain level
                    Text(
                      'Current Pain Level',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How would you rate your current pain?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('No Pain'),
                        Expanded(
                          child: Slider(
                            value: _painLevel.toDouble(),
                            min: 0,
                            max: 10,
                            divisions: 10,
                            label: _painLevel.toString(),
                            onChanged: (value) {
                              setState(() {
                                _painLevel = value.toInt();
                              });
                            },
                          ),
                        ),
                        const Text('Severe'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Sleep quality
                    Text(
                      'Sleep Quality',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How would you rate your current sleep quality?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('Poor'),
                        Expanded(
                          child: Slider(
                            value: _sleepQuality.toDouble(),
                            min: 0,
                            max: 10,
                            divisions: 10,
                            label: _sleepQuality.toString(),
                            onChanged: (value) {
                              setState(() {
                                _sleepQuality = value.toInt();
                              });
                            },
                          ),
                        ),
                        const Text('Excellent'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    
                    // Pre-existing conditions
                    Text(
                      'Pre-existing Conditions',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _conditionOptions.map((condition) {
                        return _buildSelectionChip(
                          context,
                          label: condition,
                          isSelected: _preExistingConditions.contains(condition),
                          onTap: () => _toggleCondition(condition),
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
                      onPressed: () => context.go(AppRoutes.onboardingDemographics),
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
