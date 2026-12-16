import 'package:flutter/material.dart';
import '../models/workout.dart';

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback onToggle;

  const WorkoutCard({
    super.key,
    required this.workout,
    required this.onToggle,
  });

  Color get categoryColor {
    switch (workout.category) {
      case 'Strength':
        return const Color(0xFFB8F36B);
      case 'Cardio':
        return const Color(0xFFFFA45B);
      case 'Yoga':
        return const Color(0xFF9D91FF);
      default:
        return const Color(0xFF65D9D0);
    }
  }

  IconData get categoryIcon {
    switch (workout.category) {
      case 'Strength':
        return Icons.fitness_center;
      case 'Cardio':
        return Icons.directions_run;
      case 'Yoga':
        return Icons.self_improvement;
      default:
        return Icons.sports_gymnastics;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF19231F),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: categoryColor.withOpacity(0.13),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(categoryIcon, color: categoryColor, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(workout.name,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(
                  '${workout.category}  •  ${workout.durationMinutes} min',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          Checkbox(
            value: workout.isDone,
            activeColor: const Color(0xFFB8F36B),
            checkColor: const Color(0xFF101713),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5)),
            onChanged: (_) => onToggle(),
          ),
        ],
      ),
    );
  }
}