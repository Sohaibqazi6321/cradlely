import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Demographics page for the onboarding flow (Step 2)
class OnboardingDemographicsPage extends ConsumerStatefulWidget {
  const OnboardingDemographicsPage({super.key});

  @override
  ConsumerState<OnboardingDemographicsPage> createState() => _OnboardingDemographicsPageState();
}

class _OnboardingDemographicsPageState extends ConsumerState<OnboardingDemographicsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  DateTime? _babyDob;
  String? _timezone;
  bool _hasPartner = true;

  @override
  void initState() {
    super.initState();
    // Load saved data if available
    _loadSavedData();
    
    // Default timezone to device timezone
    _timezone = DateTime.now().timeZoneName;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _loadSavedData() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final demographics = onboardingBox.get('demographics');
    
    if (demographics != null) {
      _nameController.text = demographics['name'] ?? '';
      _ageController.text = demographics['age']?.toString() ?? '';
      _babyDob = demographics['babyDob'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(demographics['babyDob']) 
          : null;
      _timezone = demographics['timezone'] ?? DateTime.now().timeZoneName;
      _hasPartner = demographics['hasPartner'] ?? true;
    }
  }

  void _saveData() {
    if (!_formKey.currentState!.validate() || _babyDob == null) {
      // Show error for baby DOB if not selected
      if (_babyDob == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select your baby\'s date of birth')),
        );
      }
      return;
    }

    // Save data to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('demographics', {
      'name': _nameController.text,
      'age': int.tryParse(_ageController.text) ?? 0,
      'babyDob': _babyDob!.millisecondsSinceEpoch,
      'timezone': _timezone,
      'hasPartner': _hasPartner,
    });

    // Update onboarding state
    ref.read(onboardingProvider.notifier).updateDemographics(
      name: _nameController.text,
      age: int.tryParse(_ageController.text) ?? 0,
      babyDob: _babyDob!,
      timezone: _timezone!,
      hasPartner: _hasPartner,
    );

    // Navigate to next page
    context.go(AppRoutes.onboardingMedical);
  }

  Future<void> _selectBabyDob() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _babyDob ?? DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Theme.of(context).colorScheme.onPrimary,
              surface: Theme.of(context).colorScheme.surface,
              onSurface: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null && picked != _babyDob) {
      setState(() {
        _babyDob = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('About You'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.onboardingWelcome),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 1 / 6, // Step 1 of 6
              backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
            ),
            
            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Let\'s get to know you',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'We\'ll use this information to personalize your recovery journey.',
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 32),
                      
                      // Name field
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Your Name',
                          hintText: 'Enter your name',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        textCapitalization: TextCapitalization.words,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      
                      // Age field
                      TextFormField(
                        controller: _ageController,
                        decoration: const InputDecoration(
                          labelText: 'Your Age',
                          hintText: 'Enter your age',
                          prefixIcon: Icon(Icons.cake_outlined),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your age';
                          }
                          final age = int.tryParse(value);
                          if (age == null || age < 18 || age > 60) {
                            return 'Please enter a valid age between 18 and 60';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      
                      // Baby DOB field
                      GestureDetector(
                        onTap: _selectBabyDob,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.child_care_outlined,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Baby\'s Date of Birth',
                                      style: TextStyle(
                                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _babyDob != null
                                          ? DateFormat('MMMM d, yyyy').format(_babyDob!)
                                          : 'Select date',
                                      style: TextStyle(
                                        color: _babyDob != null
                                            ? theme.colorScheme.onSurface
                                            : theme.colorScheme.onSurface.withOpacity(0.5),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.calendar_today_outlined,
                                color: theme.colorScheme.primary,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Partner status
                      Text(
                        'Do you have a partner helping with childcare?',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildSelectionTile(
                              context,
                              isSelected: _hasPartner,
                              title: 'Yes',
                              onTap: () => setState(() => _hasPartner = true),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildSelectionTile(
                              context,
                              isSelected: !_hasPartner,
                              title: 'No',
                              onTap: () => setState(() => _hasPartner = false),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 48),
                    ],
                  ),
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
                      onPressed: () => context.go(AppRoutes.onboardingWelcome),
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
