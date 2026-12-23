
import 'package:flutter/material.dart';
import '../models/workout.dart';

const Color lime = Color(0xFFC7F36B);
const Color panel = Color(0xFF151D19);
const Color muted = Color(0xFF91A097);

class WorkoutCard extends StatelessWidget {
  final Workout workout;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  const WorkoutCard({
    super.key,
    required this.workout,
    required this.onTap,
    required this.onToggle,
  });

  Color get categoryColor {
    switch (workout.category) {
      case 'Strength':
        return lime;
      case 'Cardio':
        return const Color(0xFFFFA76B);
      case 'Yoga':
        return const Color(0xFFB6A2FF);
      default:
        return const Color(0xFF8FE3C0);
    }
  }

  IconData get categoryIcon {
    switch (workout.category) {
      case 'Strength':
        return Icons.fitness_center_rounded;
      case 'Cardio':
        return Icons.directions_run_rounded;
      case 'Yoga':
        return Icons.self_improvement_rounded;
      default:
        return Icons.accessibility_new_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(21),
      child: Container(
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: panel,
          borderRadius: BorderRadius.circular(21),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(17),
                gradient: LinearGradient(
                  colors: [
                    categoryColor.withValues(alpha: 0.30),
                    categoryColor.withValues(alpha: 0.06),
                  ],
                ),
              ),
              child: Icon(
                categoryIcon,
                color: categoryColor,
                size: 29,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    workout.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${workout.category} • ${workout.difficulty}',
                    style: const TextStyle(
                      color: muted,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        color: muted,
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${workout.durationMinutes} min',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.local_fire_department,
                        color: Color(0xFFFFA76B),
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${workout.calories} kcal',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onToggle,
              child: CircleAvatar(
                radius: 17,
                backgroundColor: workout.isDone
                    ? lime
                    : Colors.white.withValues(alpha: 0.08),
                child: Icon(
                  workout.isDone
                      ? Icons.check
                      : Icons.add,
                  size: 19,
                  color: workout.isDone
                      ? const Color(0xFF0B100E)
                      : lime,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
