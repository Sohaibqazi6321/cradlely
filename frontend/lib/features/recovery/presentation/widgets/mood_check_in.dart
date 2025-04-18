import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// State providers for mood tracking
final moodProvider = StateProvider<String>((ref) => 'neutral');
final energyProvider = StateProvider<String>((ref) => 'moderate');
final painProvider = StateProvider<String>((ref) => 'none');

class MoodCheckIn extends ConsumerWidget {
  const MoodCheckIn({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mood = ref.watch(moodProvider);
    final energy = ref.watch(energyProvider);
    final pain = ref.watch(painProvider);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mood selection
            const Text(
              'Mood',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildMoodOption(context, ref, 'very_low', '😢', 'Very Low', mood),
                _buildMoodOption(context, ref, 'low', '🙁', 'Low', mood),
                _buildMoodOption(context, ref, 'neutral', '😐', 'Neutral', mood),
                _buildMoodOption(context, ref, 'good', '🙂', 'Good', mood),
                _buildMoodOption(context, ref, 'great', '😄', 'Great', mood),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Energy level slider
            Row(
              children: [
                const Text(
                  'Energy Level',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatEnergyLevel(energy),
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            Slider(
              value: _energyLevelToValue(energy),
              onChanged: (value) {
                ref.read(energyProvider.notifier).state = _valueToEnergyLevel(value);
              },
              divisions: 4,
              label: _formatEnergyLevel(energy),
            ),
            
            const SizedBox(height: 16),
            
            // Pain level slider
            Row(
              children: [
                const Text(
                  'Pain Level',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatPainLevel(pain),
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            Slider(
              value: _painLevelToValue(pain),
              onChanged: (value) {
                ref.read(painProvider.notifier).state = _valueToPainLevel(value);
              },
              divisions: 4,
              label: _formatPainLevel(pain),
              activeColor: _getPainColor(pain),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildMoodOption(
    BuildContext context, 
    WidgetRef ref, 
    String value, 
    String emoji, 
    String label, 
    String selectedMood,
  ) {
    final isSelected = value == selectedMood;
    final colorScheme = Theme.of(context).colorScheme;
    
    return InkWell(
      onTap: () {
        ref.read(moodProvider.notifier).state = value;
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? colorScheme.primary : Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? colorScheme.primary : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Helper methods for energy level
  double _energyLevelToValue(String energy) {
    switch (energy) {
      case 'exhausted': return 0.0;
      case 'tired': return 0.25;
      case 'moderate': return 0.5;
      case 'energetic': return 0.75;
      case 'very_energetic': return 1.0;
      default: return 0.5;
    }
  }
  
  String _valueToEnergyLevel(double value) {
    if (value <= 0.125) return 'exhausted';
    if (value <= 0.375) return 'tired';
    if (value <= 0.625) return 'moderate';
    if (value <= 0.875) return 'energetic';
    return 'very_energetic';
  }
  
  String _formatEnergyLevel(String energy) {
    switch (energy) {
      case 'exhausted': return 'Exhausted';
      case 'tired': return 'Tired';
      case 'moderate': return 'Moderate';
      case 'energetic': return 'Energetic';
      case 'very_energetic': return 'Very Energetic';
      default: return 'Moderate';
    }
  }
  
  // Helper methods for pain level
  double _painLevelToValue(String pain) {
    switch (pain) {
      case 'none': return 0.0;
      case 'mild': return 0.25;
      case 'moderate': return 0.5;
      case 'severe': return 0.75;
      case 'extreme': return 1.0;
      default: return 0.0;
    }
  }
  
  String _valueToPainLevel(double value) {
    if (value <= 0.125) return 'none';
    if (value <= 0.375) return 'mild';
    if (value <= 0.625) return 'moderate';
    if (value <= 0.875) return 'severe';
    return 'extreme';
  }
  
  String _formatPainLevel(String pain) {
    switch (pain) {
      case 'none': return 'None';
      case 'mild': return 'Mild';
      case 'moderate': return 'Moderate';
      case 'severe': return 'Severe';
      case 'extreme': return 'Extreme';
      default: return 'None';
    }
  }
  
  Color _getPainColor(String pain) {
    switch (pain) {
      case 'none': return Colors.green;
      case 'mild': return Colors.lightGreen;
      case 'moderate': return Colors.amber;
      case 'severe': return Colors.orange;
      case 'extreme': return Colors.red;
      default: return Colors.green;
    }
  }
} 