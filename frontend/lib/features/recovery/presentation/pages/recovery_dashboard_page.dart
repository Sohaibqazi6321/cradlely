import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:cradlely/core/router/app_router.dart';
import 'package:cradlely/core/theme/app_theme.dart';
import 'package:cradlely/features/onboarding/domain/providers/onboarding_provider.dart';
import 'package:cradlely/main.dart';

/// Recovery dashboard page - the main screen of the app
class RecoveryDashboardPage extends ConsumerStatefulWidget {
  const RecoveryDashboardPage({super.key});

  @override
  ConsumerState<RecoveryDashboardPage> createState() => _RecoveryDashboardPageState();
}

class _RecoveryDashboardPageState extends ConsumerState<RecoveryDashboardPage> {
  // Daily checklist items
  bool _hydrationCompleted = false;
  bool _pelvicFloorCompleted = false;
  bool _moodCheckCompleted = false;
  bool _napCompleted = false;
  
  // Hydration tracking
  int _waterCups = 0;
  final int _targetCups = 8;
  
  // Mood tracking
  String? _selectedMood;
  int _energyLevel = 3;
  
  // Daily affirmation
  final List<String> _affirmations = [
    "You're doing an amazing job, even when it feels hard.",
    "Your body is healing a little more each day.",
    "It's okay to prioritize your needs today.",
    "Small steps lead to big progress in recovery.",
    "You are stronger than you know.",
    "Today is a new opportunity to nurture yourself.",
    "Rest is productive for your healing journey.",
    "Your well-being matters just as much as your baby's.",
  ];
  late String _todayAffirmation;
  
  @override
  void initState() {
    super.initState();
    _loadSavedData();
    _setRandomAffirmation();
  }
  
  void _setRandomAffirmation() {
    final random = DateTime.now().day % _affirmations.length;
    _todayAffirmation = _affirmations[random];
  }
  
  void _loadSavedData() {
    final recoveryBox = Hive.box(HiveBoxes.recovery);
    final dailyCheckinsBox = Hive.box(HiveBoxes.dailyCheckins);
    
    // Get today's date as a string for the key
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final todayData = dailyCheckinsBox.get(today);
    
    if (todayData != null) {
      setState(() {
        _hydrationCompleted = todayData['hydrationCompleted'] ?? false;
        _pelvicFloorCompleted = todayData['pelvicFloorCompleted'] ?? false;
        _moodCheckCompleted = todayData['moodCheckCompleted'] ?? false;
        _napCompleted = todayData['napCompleted'] ?? false;
        _waterCups = todayData['waterCups'] ?? 0;
        _selectedMood = todayData['mood'];
        _energyLevel = todayData['energyLevel'] ?? 3;
      });
    }
  }
  
  void _saveData() {
    final dailyCheckinsBox = Hive.box(HiveBoxes.dailyCheckins);
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    
    dailyCheckinsBox.put(today, {
      'hydrationCompleted': _hydrationCompleted,
      'pelvicFloorCompleted': _pelvicFloorCompleted,
      'moodCheckCompleted': _moodCheckCompleted,
      'napCompleted': _napCompleted,
      'waterCups': _waterCups,
      'mood': _selectedMood,
      'energyLevel': _energyLevel,
      'date': today,
    });
  }
  
  void _incrementWaterCups() {
    if (_waterCups < _targetCups) {
      setState(() {
        _waterCups++;
        if (_waterCups >= _targetCups) {
          _hydrationCompleted = true;
        }
      });
      _saveData();
    }
  }
  
  void _decrementWaterCups() {
    if (_waterCups > 0) {
      setState(() {
        _waterCups--;
        if (_waterCups < _targetCups) {
          _hydrationCompleted = false;
        }
      });
      _saveData();
    }
  }
  
  void _togglePelvicFloor() {
    setState(() {
      _pelvicFloorCompleted = !_pelvicFloorCompleted;
    });
    _saveData();
    
    if (_pelvicFloorCompleted) {
      _showPelvicFloorExerciseModal();
    }
  }
  
  void _toggleNap() {
    setState(() {
      _napCompleted = !_napCompleted;
    });
    _saveData();
  }
  
  void _showMoodCheckModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildMoodCheckModal(),
    );
  }
  
  void _showPelvicFloorExerciseModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildPelvicFloorExerciseModal(),
    );
  }
  
  Widget _buildMoodCheckModal() {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Modal header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'How are you feeling today?',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Mood selection
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMoodOption(context, '😫', 'Exhausted'),
              _buildMoodOption(context, '😔', 'Sad'),
              _buildMoodOption(context, '😐', 'Okay'),
              _buildMoodOption(context, '🙂', 'Good'),
              _buildMoodOption(context, '😊', 'Great'),
            ],
          ),
          const SizedBox(height: 32),
          
          // Energy level
          Text(
            'Energy Level',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Low'),
              Expanded(
                child: Slider(
                  value: _energyLevel.toDouble(),
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _energyLevel.toString(),
                  onChanged: (value) {
                    setState(() {
                      _energyLevel = value.toInt();
                    });
                  },
                ),
              ),
              const Text('High'),
            ],
          ),
          const SizedBox(height: 24),
          
          // Submit button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _moodCheckCompleted = true;
                });
                _saveData();
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
  
  Widget _buildPelvicFloorExerciseModal() {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.background,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Modal header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pelvic Floor Exercise',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Exercise instructions
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kegel Exercise',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '1. Sit or lie down comfortably',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 4),
                const Text(
                  '2. Tighten your pelvic floor muscles (as if stopping urination)',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 4),
                const Text(
                  '3. Hold for 5 seconds, then relax for 5 seconds',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 4),
                const Text(
                  '4. Repeat 10 times, 3 times daily',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          // Important note
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: theme.colorScheme.primary.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'If you experience pain, stop and consult your healthcare provider.',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Close button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
  
  Widget _buildMoodOption(BuildContext context, String emoji, String label) {
    final theme = Theme.of(context);
    final isSelected = _selectedMood == emoji;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMood = emoji;
        });
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected 
                  ? theme.colorScheme.primary.withOpacity(0.2) 
                  : theme.colorScheme.surface,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected 
                    ? theme.colorScheme.primary 
                    : theme.colorScheme.surface,
                width: 2,
              ),
            ),
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 24),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: isSelected 
                  ? theme.colorScheme.primary 
                  : theme.colorScheme.onBackground,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onboardingState = ref.watch(onboardingProvider);
    
    // Calculate baby age for display
    String babyAge = 'Your Baby';
    if (onboardingState.babyDob != null) {
      final now = DateTime.now();
      final difference = now.difference(onboardingState.babyDob!);
      final weeks = (difference.inDays / 7).floor();
      
      if (weeks < 1) {
        babyAge = 'Week 1';
      } else {
        babyAge = 'Week ${weeks + 1}';
      }
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Hi, ${onboardingState.name ?? 'there'}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => context.go(AppRoutes.profile),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              _handleLogout(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.go(AppRoutes.settings),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Weekly header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.primary.withOpacity(0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      babyAge,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onPrimary.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Focus on gentle movement',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _todayAffirmation,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Daily checklist
              Text(
                'Today\'s Checklist',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              // Hydration tracker
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.water_drop_outlined,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Hydration',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Checkbox(
                          value: _hydrationCompleted,
                          onChanged: (value) {
                            setState(() {
                              _hydrationCompleted = value ?? false;
                              if (_hydrationCompleted) {
                                _waterCups = _targetCups;
                              } else {
                                _waterCups = 0;
                              }
                            });
                            _saveData();
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Goal: $_targetCups cups of water',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: _waterCups / _targetCups,
                        minHeight: 12,
                        backgroundColor: theme.colorScheme.primary.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$_waterCups of $_targetCups cups',
                          style: theme.textTheme.bodyMedium,
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: _decrementWaterCups,
                              visualDensity: VisualDensity.compact,
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline),
                              onPressed: _incrementWaterCups,
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Pelvic floor exercises
              _buildChecklistItem(
                context,
                icon: Icons.fitness_center_outlined,
                title: 'Pelvic Floor Exercises',
                subtitle: 'Strengthen your pelvic floor muscles',
                isCompleted: _pelvicFloorCompleted,
                onTap: _togglePelvicFloor,
              ),
              const SizedBox(height: 16),
              
              // Mood check-in
              _buildChecklistItem(
                context,
                icon: Icons.emoji_emotions_outlined,
                title: 'Mood Check-in',
                subtitle: _selectedMood != null 
                    ? 'Feeling $_selectedMood today' 
                    : 'How are you feeling today?',
                isCompleted: _moodCheckCompleted,
                onTap: () {
                  _showMoodCheckModal();
                },
              ),
              const SizedBox(height: 16),
              
              // Nap reminder
              _buildChecklistItem(
                context,
                icon: Icons.nightlight_outlined,
                title: 'Rest Period',
                subtitle: 'Take a short nap when baby sleeps',
                isCompleted: _napCompleted,
                onTap: _toggleNap,
              ),
              const SizedBox(height: 24),
              
              // Weekly progress
              Text(
                'Weekly Progress',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'This Week',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          DateFormat('MMM d').format(DateTime.now().subtract(const Duration(days: 6))) +
                          ' - ' +
                          DateFormat('MMM d').format(DateTime.now()),
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(7, (index) {
                        final day = DateTime.now().subtract(Duration(days: 6 - index));
                        final isToday = index == 6;
                        
                        return _buildDayProgress(
                          context,
                          day: DateFormat('E').format(day)[0],
                          isCompleted: index < 5 || _getCompletionPercentage() > 0,
                          completionPercentage: index < 5 ? 1.0 : _getCompletionPercentage(),
                          isToday: isToday,
                        );
                      }),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              // Suggested content
              Text(
                'Suggested For You',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              // Content cards
              _buildContentCard(
                context,
                title: 'Gentle Postpartum Stretches',
                description: 'Safe stretches to relieve tension and improve circulation',
                icon: Icons.self_improvement_outlined,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 12),
              _buildContentCard(
                context,
                title: 'Nutrition for Recovery',
                description: 'Foods that promote healing and energy',
                icon: Icons.restaurant_outlined,
                color: theme.colorScheme.secondary,
              ),
              const SizedBox(height: 12),
              _buildContentCard(
                context,
                title: 'Managing Baby Blues',
                description: 'Understanding your emotions in the first weeks',
                icon: Icons.psychology_outlined,
                color: theme.colorScheme.tertiary,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
  
  double _getCompletionPercentage() {
    int completed = 0;
    int total = 4;
    
    if (_hydrationCompleted) completed++;
    if (_pelvicFloorCompleted) completed++;
    if (_moodCheckCompleted) completed++;
    if (_napCompleted) completed++;
    
    return completed / total;
  }
  
  Widget _buildChecklistItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            Checkbox(
              value: isCompleted,
              onChanged: (value) => onTap(),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildDayProgress(
    BuildContext context, {
    required String day,
    required bool isCompleted,
    required double completionPercentage,
    required bool isToday,
  }) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        Text(
          day,
          style: TextStyle(
            fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
            color: isToday 
                ? theme.colorScheme.primary 
                : theme.colorScheme.onBackground,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 24,
          height: 80,
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: isToday 
                ? Border.all(color: theme.colorScheme.primary, width: 2) 
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 24,
                height: 80 * completionPercentage,
                decoration: BoxDecoration(
                  color: isCompleted 
                      ? theme.colorScheme.primary 
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  void _handleLogout(BuildContext context) {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Clear authentication state
              final userBox = Hive.box(HiveBoxes.user);
              userBox.put('authenticated', false);
              
              // Navigate to sign-in page
              Navigator.pop(context); // Close dialog
              context.go(AppRoutes.signIn);
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  Widget _buildContentCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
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
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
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
          Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: theme.colorScheme.onSurface.withOpacity(0.5),
          ),
        ],
      ),
    );
  }
}
