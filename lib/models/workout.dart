class Workout {
  final String name;
  final String category;
  final int durationMinutes;
  bool isDone;

  Workout({
    required this.name,
    required this.category,
    required this.durationMinutes,
    this.isDone = false,
  });
}