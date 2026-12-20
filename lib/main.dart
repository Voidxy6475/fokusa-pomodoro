import 'package:flutter/material.dart';
import 'controllers/tomodoro_controller.dart';
import 'screens/onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const TomodoroApp());
}

class TomodoroApp extends StatefulWidget {
  const TomodoroApp({super.key});

  @override
  State<TomodoroApp> createState() => _TomodoroAppState();
}

class _TomodoroAppState extends State<TomodoroApp> {
  final TomodoroController _controller = TomodoroController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tomodoro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: OnboardingScreen(controller: _controller),
    );
  }
}
