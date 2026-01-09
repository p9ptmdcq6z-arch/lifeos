import 'package:flutter/material.dart';

import '../models/task.dart';
import '../services/task_ai.dart';
import '../widgets/task_card.dart';

class PlanningScreen extends StatefulWidget {
  const PlanningScreen({super.key});

  @override
  State<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends State<PlanningScreen> {
  // 🔹 Liste de tâches (exemple)
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Faire du sport',
      description: '30 minutes de cardio',
      date: DateTime.now(),
      priority: TaskPriority.high,
    ),
    Task(
      id: '2',
      title: 'Lire',
      description: 'Lire 20 pages',
      date: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.low,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final Task? suggestedTask = TaskAI.suggestTask(_tasks);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Planning'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🤖 CARTE DE SUGGESTION IA
            Card(
              color: Colors.blueGrey.shade900,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: suggestedTask == null
                    ? const Text(
                        'Ajoute des tâches pour recevoir des suggestions intelligentes.',
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Suggestion LifeOS 🤖',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            suggestedTask.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(suggestedTask.description),
                          const SizedBox(height: 8),
                          Text(
                            TaskAI.explainSuggestion(suggestedTask),
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 24),

            // 📋 LISTE DES TÂCHES AVEC TaskCard
            Expanded(
              child: ListView.builder(
                itemCount: _tasks.length,
                itemBuilder: (context, index) {
                  final task = _tasks[index];

                  return TaskCard(
                    task: task,
                    onToggle: () {
                      setState(() {
                        task.toggleDone();
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
