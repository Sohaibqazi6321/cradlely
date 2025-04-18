import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DailyChecklist extends ConsumerWidget {
  const DailyChecklist({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Replace with actual data from provider
    final dailyTasks = [
      {
        'title': 'Stay Hydrated',
        'subtitle': '8 glasses minimum',
        'completed': false,
        'icon': Icons.water_drop,
      },
      {
        'title': 'Nap Time',
        'subtitle': '20-30 minutes',
        'completed': true,
        'icon': Icons.bedtime,
      },
      {
        'title': 'Mood Check-in',
        'subtitle': 'How are you feeling?',
        'completed': false,
        'icon': Icons.mood,
      },
      {
        'title': 'Pelvic Floor',
        'subtitle': '3 sets of exercises',
        'completed': false,
        'icon': Icons.fitness_center,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily Checklist',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ...dailyTasks.map((task) => _ChecklistItem(
                  title: task['title'] as String,
                  subtitle: task['subtitle'] as String,
                  completed: task['completed'] as bool,
                  icon: task['icon'] as IconData,
                )),
          ],
        ),
      ),
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool completed;
  final IconData icon;

  const _ChecklistItem({
    required this.title,
    required this.subtitle,
    required this.completed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
          Checkbox(
            value: completed,
            onChanged: (value) {
              // TODO: Update task completion status
            },
          ),
        ],
      ),
    );
  }
} 