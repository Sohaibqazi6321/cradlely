import 'package:flutter/material.dart';

class WeekIndicator extends StatelessWidget {
  final int weeksPostpartum;
  final int daysPostpartum;

  const WeekIndicator({
    super.key,
    required this.weeksPostpartum,
    required this.daysPostpartum,
  });

  String _getPhaseText() {
    if (daysPostpartum <= 7) {
      return 'First Week';
    } else if (daysPostpartum <= 14) {
      return 'Second Week';
    } else if (daysPostpartum <= 28) {
      return 'Weeks 3-4';
    } else if (daysPostpartum <= 60) {
      return 'Month 2';
    } else if (daysPostpartum <= 90) {
      return 'Month 3';
    } else if (daysPostpartum <= 180) {
      return 'Months 4-6';
    } else {
      return 'Months 7-12';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      color: colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Week ${weeksPostpartum + 1}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colorScheme.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _getPhaseText(),
                    style: TextStyle(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$daysPostpartum days postpartum',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (daysPostpartum % 7) / 7,
                minHeight: 8,
                backgroundColor: colorScheme.surface.withOpacity(0.3),
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Progress to Week ${weeksPostpartum + 2}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onPrimaryContainer.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 