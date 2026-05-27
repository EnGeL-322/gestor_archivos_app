class LifeGoal {
  const LifeGoal({
    required this.title,
    required this.area,
    required this.progress,
    required this.nextAction,
    required this.dueLabel,
  });

  final String title;
  final String area;
  final double progress;
  final String nextAction;
  final String dueLabel;
}
