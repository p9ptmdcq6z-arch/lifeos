import '../models/task.dart';

class TaskAI {
  /// Retourne la tâche la plus pertinente à faire maintenant
  static Task? suggestTask(List<Task> tasks) {
    if (tasks.isEmpty) return null;

    // 1️⃣ Garder uniquement les tâches non terminées
    final pendingTasks = tasks.where((task) => !task.isDone).toList();
    if (pendingTasks.isEmpty) return null;

    // 2️⃣ Trier par priorité puis par date
    pendingTasks.sort((a, b) {
      if (a.priority != b.priority) {
        return b.priority.index.compareTo(a.priority.index);
      }
      return a.date.compareTo(b.date);
    });

    // 3️⃣ Retourner la meilleure candidate
    return pendingTasks.first;
  }

  /// Explique pourquoi cette tâche est suggérée
  static String explainSuggestion(Task task) {
    final priorityText = switch (task.priority) {
      TaskPriority.high => 'haute priorité',
      TaskPriority.medium => 'priorité moyenne',
      TaskPriority.low => 'priorité basse',
    };

    return
        'Cette tâche est suggérée car elle a une $priorityText '
        'et est prévue pour le ${_formatDate(task.date)}.';
  }

  static String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
