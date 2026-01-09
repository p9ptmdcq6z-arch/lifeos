import 'package:flutter/material.dart';

import 'core/lifeos_router.dart';
import 'theme/lifeos_theme.dart';

class LifeOSApp extends StatelessWidget {
  const LifeOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeOS',
      debugShowCheckedModeBanner: false,

      // 🎨 Thème premium clair
      theme: LifeOSTheme.light,

      // 🧭 Navigation centrale
      initialRoute: '/',
      onGenerateRoute: LifeOSRouter.generateRoute,
    );
  }
}
