class Habit {
  const Habit({
    required this.name,
    required this.area,
    required this.streak,
    required this.completedToday,
  });

  final String name;
  final String area;
  final int streak;
  final bool completedToday;
}
