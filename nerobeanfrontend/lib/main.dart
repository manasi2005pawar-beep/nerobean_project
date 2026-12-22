import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const NeroBeanApp());
}

class NeroBeanApp extends StatelessWidget {
  const NeroBeanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nero Bean Coffee Roastery',

      theme: AppTheme.lightTheme,

      home: const HomeScreen(),
    );
  }
}
