import 'package:flutter/material.dart';
import 'package:cradlely/features/recovery/domain/models/recovery_model.dart';

class ActivityCard extends StatefulWidget {
  final DailyActivityModel activity;
  final Function(bool) onCompleted;

  const ActivityCard({
    super.key,
    required this.activity,
    required this.onCompleted,
  });

  @override
  State<ActivityCard> createState() => _ActivityCardState();
}

class _ActivityCardState extends State<ActivityCard> {
  late bool _isCompleted;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.activity.isCompleted;
  }

  @override
  void didUpdateWidget(ActivityCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activity.isCompleted != widget.activity.isCompleted) {
      _isCompleted = widget.activity.isCompleted;
    }
  }

  // Get icon for activity type
  IconData _getActivityIcon() {
    switch (widget.activity.activityType) {
      case 'hydration':
        return Icons.water_drop;
      case 'pelvic_floor':
        return Icons.fitness_center;
      case 'breathing':
        return Icons.air;
      case 'stretching':
        return Icons.accessibility_new;
      case 'walking':
        return Icons.directions_walk;
      case 'nutrition':
        return Icons.restaurant;
      case 'rest':
        return Icons.bedtime;
      case 'self_care':
        return Icons.spa;
      case 'social':
        return Icons.people;
      default:
        return Icons.check_circle;
    }
  }

  // Get color for activity type
  Color _getActivityColor() {
    switch (widget.activity.activityType) {
      case 'hydration':
        return Colors.blue;
      case 'pelvic_floor':
        return Colors.purple;
      case 'breathing':
        return Colors.teal;
      case 'stretching':
        return Colors.orange;
      case 'walking':
        return Colors.green;
      case 'nutrition':
        return Colors.red;
      case 'rest':
        return Colors.indigo;
      case 'self_care':
        return Colors.pink;
      case 'social':
        return Colors.amber;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final activityColor = _getActivityColor();
    
    return Card(
      elevation: 1,
      child: InkWell(
        onTap: () {
          // TODO: Navigate to activity details
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: _isCompleted ? Colors.green : Colors.transparent,
              width: _isCompleted ? 2 : 0,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Activity icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: activityColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _getActivityIcon(),
                    color: activityColor,
                    size: 30,
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Activity details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.activity.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          decoration: _isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.activity.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          decoration: _isCompleted ? TextDecoration.lineThrough : null,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (widget.activity.durationMinutes > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            '${widget.activity.durationMinutes} min',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                
                // Checkbox
                Checkbox(
                  value: _isCompleted,
                  activeColor: Colors.green,
                  onChanged: (value) {
                    setState(() {
                      _isCompleted = value ?? false;
                    });
                    widget.onCompleted(_isCompleted);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 