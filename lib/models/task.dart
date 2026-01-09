enum TaskPriority {
  low,
  medium,
  high,
}

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final TaskPriority priority;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.priority = TaskPriority.medium,
    this.isDone = false,
  });

  void toggleDone() {
    isDone = !isDone;
  }
}
