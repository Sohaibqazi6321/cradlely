import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cradlely/core/constants/app_constants.dart';

// State provider for hydration glasses
final hydrationProvider = StateProvider<int>((ref) {
  return AppConstants.defaultHydrationGlasses;
});

class HydrationTracker extends ConsumerWidget {
  const HydrationTracker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hydrationCount = ref.watch(hydrationProvider);
    final colorScheme = Theme.of(context).colorScheme;
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.water_drop,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Hydration Tracker',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '$hydrationCount/${AppConstants.targetHydrationGlasses} glasses of water',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: hydrationCount / AppConstants.targetHydrationGlasses,
                minHeight: 10,
                backgroundColor: Colors.blue.shade100,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade400),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: hydrationCount > 0
                      ? () => ref.read(hydrationProvider.notifier).state--
                      : null,
                  icon: const Icon(Icons.remove_circle_outline),
                  tooltip: 'Decrease',
                ),
                // Display water glasses
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      AppConstants.targetHydrationGlasses,
                      (index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: Icon(
                          Icons.water_drop,
                          color: index < hydrationCount
                              ? Colors.blue.shade400
                              : Colors.grey.shade300,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: hydrationCount < AppConstants.targetHydrationGlasses
                      ? () => ref.read(hydrationProvider.notifier).state++
                      : null,
                  icon: const Icon(Icons.add_circle_outline),
                  tooltip: 'Increase',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} 