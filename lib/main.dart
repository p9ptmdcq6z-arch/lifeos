import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'theme/lifeos_theme.dart';

void main() {
  runApp(const LifeOSApp());
}

class LifeOSApp extends StatelessWidget {
  const LifeOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: LifeOSTheme.darkTheme,
      home: const DashboardScreen(),
    );
  }
}
