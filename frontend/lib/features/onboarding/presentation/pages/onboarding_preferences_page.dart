import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Preferences page for the onboarding flow (Step 6)
class OnboardingPreferencesPage extends ConsumerStatefulWidget {
  const OnboardingPreferencesPage({super.key});

  @override
  ConsumerState<OnboardingPreferencesPage> createState() => _OnboardingPreferencesPageState();
}

class _OnboardingPreferencesPageState extends ConsumerState<OnboardingPreferencesPage> {
  bool _enableWearableSync = false;
  bool _enableCloudSync = false;
  String _notificationFrequency = 'Daily';
  TimeOfDay? _dndStartTime;
  TimeOfDay? _dndEndTime;

  // Available options
  final List<String> _frequencyOptions = [
    'Multiple Times Daily',
    'Daily',
    'Every Other Day',
    'Weekly',
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  void _loadSavedData() {
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    final preferences = onboardingBox.get('preferences');
    
    if (preferences != null) {
      setState(() {
        _enableWearableSync = preferences['enableWearableSync'] ?? false;
        _enableCloudSync = preferences['enableCloudSync'] ?? false;
        _notificationFrequency = preferences['notificationFrequency'] ?? 'Daily';
        
        if (preferences['dndStartTime'] != null) {
          final startTimeMinutes = preferences['dndStartTime'] as int;
          _dndStartTime = TimeOfDay(
            hour: startTimeMinutes ~/ 60,
            minute: startTimeMinutes % 60,
          );
        }
        
        if (preferences['dndEndTime'] != null) {
          final endTimeMinutes = preferences['dndEndTime'] as int;
          _dndEndTime = TimeOfDay(
            hour: endTimeMinutes ~/ 60,
            minute: endTimeMinutes % 60,
          );
        }
      });
    }
  }

  Future<void> _saveData() async {
    // Save data to Hive
    final onboardingBox = Hive.box(HiveBoxes.onboarding);
    onboardingBox.put('preferences', {
      'enableWearableSync': _enableWearableSync,
      'enableCloudSync': _enableCloudSync,
      'notificationFrequency': _notificationFrequency,
      'dndStartTime': _dndStartTime != null
          ? _dndStartTime!.hour * 60 + _dndStartTime!.minute
          : null,
      'dndEndTime': _dndEndTime != null
          ? _dndEndTime!.hour * 60 + _dndEndTime!.minute
          : null,
    });

    // Update onboarding state
    ref.read(onboardingProvider.notifier).updatePreferences(
      enableWearableSync: _enableWearableSync,
      enableCloudSync: _enableCloudSync,
      notificationFrequency: _notificationFrequency,
      dndStartTime: _dndStartTime != null
          ? DateTime(2022, 1, 1, _dndStartTime!.hour, _dndStartTime!.minute)
          : null,
      dndEndTime: _dndEndTime != null
          ? DateTime(2022, 1, 1, _dndEndTime!.hour, _dndEndTime!.minute)
          : null,
    );

    // Complete onboarding
    await ref.read(onboardingProvider.notifier).completeOnboarding();

    // Navigate to summary page
    if (mounted) {
      context.go(AppRoutes.onboardingSummary);
    }
  }

  Future<void> _selectDndStartTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _dndStartTime ?? const TimeOfDay(hour: 22, minute: 0),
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
    
    if (picked != null && picked != _dndStartTime) {
      setState(() {
        _dndStartTime = picked;
      });
    }
  }

  Future<void> _selectDndEndTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _dndEndTime ?? const TimeOfDay(hour: 7, minute: 0),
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
    
    if (picked != null && picked != _dndEndTime) {
      setState(() {
        _dndEndTime = picked;
      });
    }
  }

  String _formatTimeOfDay(TimeOfDay? timeOfDay) {
    if (timeOfDay == null) {
      return 'Not set';
    }
    
    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      timeOfDay.hour,
      timeOfDay.minute,
    );
    
    return DateFormat.jm().format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preferences'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go(AppRoutes.onboardingGoals),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress indicator
            LinearProgressIndicator(
              value: 5 / 6, // Step 5 of 6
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
                      'App Preferences',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Customize your experience with these optional settings.',
                      style: theme.textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    
                    // Wearable sync
                    _buildSwitchTile(
                      context,
                      title: 'Sync with Wearables',
                      subtitle: 'Connect with Apple Health, Google Fit, or Fitbit to track steps, sleep, and more.',
                      value: _enableWearableSync,
                      onChanged: (value) => setState(() => _enableWearableSync = value),
                      icon: Icons.watch_outlined,
                    ),
                    const SizedBox(height: 24),
                    
                    // Cloud sync
                    _buildSwitchTile(
                      context,
                      title: 'Enable Cloud Sync',
                      subtitle: 'Securely back up your data and access it across multiple devices.',
                      value: _enableCloudSync,
                      onChanged: (value) => setState(() => _enableCloudSync = value),
                      icon: Icons.cloud_outlined,
                    ),
                    const SizedBox(height: 24),
                    
                    // Notification frequency
                    Text(
                      'Notification Frequency',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'How often would you like to receive reminders and updates?',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _frequencyOptions.map((frequency) {
                        return _buildSelectionChip(
                          context,
                          label: frequency,
                          isSelected: _notificationFrequency == frequency,
                          onTap: () => setState(() => _notificationFrequency = frequency),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                    
                    // Do Not Disturb times
                    Text(
                      'Do Not Disturb Hours',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Set quiet hours when you don\'t want to receive notifications.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    
                    // DND start time
                    GestureDetector(
                      onTap: _selectDndStartTime,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.bedtime_outlined,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Start Time',
                                    style: TextStyle(
                                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatTimeOfDay(_dndStartTime),
                                    style: TextStyle(
                                      color: _dndStartTime != null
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
                              Icons.access_time,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // DND end time
                    GestureDetector(
                      onTap: _selectDndEndTime,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.wb_sunny_outlined,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'End Time',
                                    style: TextStyle(
                                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _formatTimeOfDay(_dndEndTime),
                                    style: TextStyle(
                                      color: _dndEndTime != null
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
                              Icons.access_time,
                              color: theme.colorScheme.primary,
                            ),
                          ],
                        ),
                      ),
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
                      onPressed: () => context.go(AppRoutes.onboardingGoals),
                      child: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveData,
                      child: const Text('Finish'),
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

  Widget _buildSwitchTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: theme.colorScheme.primary,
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
                  subtitle,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: theme.colorScheme.primary,
          ),
        ],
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
