import 'package:flutter/material.dart';
import 'controllers/tomodoro_controller.dart';
import 'database/app_database.dart';
import 'screens/onboarding_screen.dart';
import 'services/database_bridge.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();
  final controller = TomodoroController(bridge: DatabaseBridge(database));
  await controller.loadFromDatabase();
  runApp(TomodoroApp(controller: controller, database: database));
}

class TomodoroApp extends StatefulWidget {
  const TomodoroApp({ 
    super.key,
    required this.controller,
    required this.database,
  });

  final TomodoroController controller;
  final AppDatabase database;

  @override
  State<TomodoroApp> createState() => _TomodoroAppState();
}

class _TomodoroAppState extends State<TomodoroApp> {
  @override
  void dispose() {
    widget.controller.dispose();
    widget.database.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tomodoro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: OnboardingScreen(controller: widget.controller),
    );
  }
}
