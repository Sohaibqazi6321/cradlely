import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/features/onboarding/controllers/onboarding_controller.dart';
import 'package:cradlely/features/onboarding/domain/models/onboarding_model.dart';
import 'package:uuid/uuid.dart';

class OnboardingForm extends ConsumerStatefulWidget {
  const OnboardingForm({super.key});

  @override
  ConsumerState<OnboardingForm> createState() => _OnboardingFormState();
}

class _OnboardingFormState extends ConsumerState<OnboardingForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  bool _hasPartner = false;
  DateTime? _babyDob;
  bool _multipleBirth = false;
  int _numberOfBabies = 1;
  String _deliveryType = 'vaginal';
  String _painLevel = 'moderate';
  String _sleepQuality = 'fair';
  List<String> _preExistingConditions = [];
  String _employmentStatus = 'on_leave';
  String _livingSetup = 'with_partner';
  List<String> _emotionalGoals = [];
  List<String> _recoveryGoals = [];
  String _notificationTone = 'gentle';
  String _preferredContentFormat = 'text';
  TimeOfDay? _dndStartTime;
  TimeOfDay? _dndEndTime;
  bool _enableWearableSync = false;
  bool _enableCloudSync = true;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      final controller = ref.read(onboardingControllerProvider.notifier);
      
      final onboardingData = OnboardingModel(
        id: const Uuid().v4(),
        name: _nameController.text,
        age: int.parse(_ageController.text),
        email: _emailController.text,
        hasPartner: _hasPartner,
        babyDob: _babyDob ?? DateTime.now(),
        multipleBirth: _multipleBirth,
        numberOfBabies: _numberOfBabies,
        deliveryType: _deliveryType,
        painLevel: _painLevel,
        sleepQuality: _sleepQuality,
        preExistingConditions: _preExistingConditions,
        employmentStatus: _employmentStatus,
        livingSetup: _livingSetup,
        emotionalGoals: _emotionalGoals,
        recoveryGoals: _recoveryGoals,
        notificationTone: _notificationTone,
        preferredContentFormat: _preferredContentFormat,
        dndStartTime: _dndStartTime?.format(context) ?? '22:00',
        dndEndTime: _dndEndTime?.format(context) ?? '07:00',
        enableWearableSync: _enableWearableSync,
        enableCloudSync: _enableCloudSync,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      controller.updateFormData(onboardingData);
      final success = await controller.submitOnboarding();
      
      if (success && mounted) {
        // Navigate to next screen or show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Onboarding completed successfully')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingControllerProvider);
    
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Basic Information (Updated)',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                hintText: 'Enter your full name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ageController,
              decoration: const InputDecoration(
                labelText: 'Age',
                hintText: 'Enter your age',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your age';
                }
                final age = int.tryParse(value);
                if (age == null || age < 18 || age > 50) {
                  return 'Please enter a valid age between 18 and 50';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Enter your email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!value.contains('@')) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Do you have a partner?'),
              value: _hasPartner,
              onChanged: (value) {
                setState(() {
                  _hasPartner = value;
                });
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Baby\'s Date of Birth'),
              subtitle: Text(_babyDob?.toString() ?? 'Not set'),
              trailing: IconButton(
                icon: const Icon(Icons.calendar_today),
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now().subtract(const Duration(days: 365)),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() {
                      _babyDob = date;
                    });
                  }
                },
              ),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Multiple Birth'),
              value: _multipleBirth,
              onChanged: (value) {
                setState(() {
                  _multipleBirth = value;
                });
              },
            ),
            if (_multipleBirth) ...[
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _numberOfBabies.toString(),
                decoration: const InputDecoration(
                  labelText: 'Number of Babies',
                  hintText: 'Enter number of babies',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  setState(() {
                    _numberOfBabies = int.tryParse(value) ?? 1;
                  });
                },
              ),
            ],
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _deliveryType,
              decoration: const InputDecoration(
                labelText: 'Delivery Type',
                hintText: 'Select delivery type',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'vaginal',
                  child: Text('Vaginal'),
                ),
                DropdownMenuItem(
                  value: 'c_section',
                  child: Text('C-Section'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _deliveryType = value ?? 'vaginal';
                });
              },
            ),
            const SizedBox(height: 24),
            if (state.error != null)
              Text(
                state.error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (state.isLoading)
              const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 16),
            Text(
              'This information helps us personalize your recovery journey.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
} 