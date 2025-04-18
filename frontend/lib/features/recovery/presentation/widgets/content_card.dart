import 'package:flutter/material.dart';
import 'package:cradlely/features/recovery/domain/models/recovery_model.dart';

class ContentCard extends StatelessWidget {
  final ContentItemModel content;

  const ContentCard({
    super.key,
    required this.content,
  });

  // Get icon for content type
  IconData _getContentIcon() {
    switch (content.contentType) {
      case 'video':
        return Icons.video_library;
      case 'audio':
        return Icons.headphones;
      case 'article':
        return Icons.article;
      case 'infographic':
        return Icons.insert_chart;
      case 'exercise':
        return Icons.fitness_center;
      default:
        return Icons.file_copy;
    }
  }

  // Get color for content type
  Color _getContentColor() {
    switch (content.contentType) {
      case 'video':
        return Colors.red;
      case 'audio':
        return Colors.purple;
      case 'article':
        return Colors.blue;
      case 'infographic':
        return Colors.green;
      case 'exercise':
        return Colors.orange;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final contentColor = _getContentColor();
    final colorScheme = Theme.of(context).colorScheme;
    
    return Card(
      margin: const EdgeInsets.only(right: 16, bottom: 8),
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: () {
          // TODO: Navigate to content detail page or open URL
        },
        child: SizedBox(
          width: 160,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Content thumbnail
              Stack(
                children: [
                  if (content.thumbnailUrl != null && content.thumbnailUrl!.isNotEmpty)
                    Image.network(
                      content.thumbnailUrl!,
                      height: 90,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 90,
                          width: double.infinity,
                          color: contentColor.withOpacity(0.2),
                          child: Icon(
                            _getContentIcon(),
                            color: contentColor,
                            size: 40,
                          ),
                        );
                      },
                    )
                  else
                    Container(
                      height: 90,
                      width: double.infinity,
                      color: contentColor.withOpacity(0.2),
                      child: Icon(
                        _getContentIcon(),
                        color: contentColor,
                        size: 40,
                      ),
                    ),
                    
                  // Content type badge
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: contentColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        content.contentType.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  
                  // Duration badge (if applicable)
                  if (content.durationMinutes != null)
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          '${content.durationMinutes} min',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              
              // Content details
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      content.description,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (content.expertReviewed)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Icon(
                              Icons.verified,
                              color: colorScheme.primary,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Expert Reviewed',
                              style: TextStyle(
                                fontSize: 10,
                                color: colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 