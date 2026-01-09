import 'package:flutter/material.dart';
import '../widgets/water_wave_background.dart';
import '../widgets/lifeos_assistant.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const WaterWaveBackground(), // 🌊 arrière-plan animé
        SafeArea(
          child: Column(
            children: const [
              SizedBox(height: 40),
              LifeOSAssistant(),
            ],
          ),
        ),
      ],
    );
  }
}
