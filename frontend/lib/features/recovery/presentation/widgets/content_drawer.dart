import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContentDrawer extends ConsumerWidget {
  const ContentDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: Replace with actual data from provider
    final contentRecommendations = [
      {
        'type': 'video',
        'title': 'Gentle Postpartum Exercises',
        'description': 'Safe movements for early recovery',
        'duration': '10 min',
        'icon': Icons.video_library,
      },
      {
        'type': 'article',
        'title': 'Understanding Your Body',
        'description': 'What to expect in the first weeks',
        'duration': '5 min read',
        'icon': Icons.article,
      },
      {
        'type': 'audio',
        'title': 'Guided Meditation',
        'description': 'Stress relief and relaxation',
        'duration': '15 min',
        'icon': Icons.headphones,
      },
    ];

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.menu_book,
                  size: 48,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 8),
                Text(
                  'Recommended Content',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: contentRecommendations.length,
              itemBuilder: (context, index) {
                final content = contentRecommendations[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  child: ListTile(
                    leading: Icon(
                      content['icon'] as IconData,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(content['title'] as String),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(content['description'] as String),
                        const SizedBox(height: 4),
                        Text(
                          content['duration'] as String,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                    onTap: () {
                      // TODO: Open content
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
} 