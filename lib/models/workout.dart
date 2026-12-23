
class Workout {
  final String name;
  final String category;
  final int durationMinutes;
  final int calories;
  final String difficulty;
  final String description;

  bool isDone;

  Workout({
    required this.name,
    required this.category,
    required this.durationMinutes,
    required this.calories,
    required this.difficulty,
    required this.description,
    this.isDone = false,
  });
}
