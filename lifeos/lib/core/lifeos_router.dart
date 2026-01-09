import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/notes_screen.dart';
import '../screens/planning_screen.dart';

class LifeOSRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/notes':
        return MaterialPageRoute(builder: (_) => const NotesScreen());
      case '/planning':
        return MaterialPageRoute(builder: (_) => const PlanningScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Page introuvable')),
          ),
        );
    }
  }
}
