import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/notes_screen.dart';
import '../screens/planning_screen.dart';

class PremiumNav extends StatefulWidget {
  const PremiumNav({super.key});

  @override
  State<PremiumNav> createState() => _PremiumNavState();
}

class _PremiumNavState extends State<PremiumNav> {
  int index = 0;

  final pages = const [
    HomeScreen(),
    NotesScreen(),
    PlanningScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(icon: Icon(Icons.note), label: 'Notes'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Planning'),
        ],
      ),
    );
  }
}
