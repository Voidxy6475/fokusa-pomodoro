import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'plans_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

class MainShell extends StatelessWidget {
  final TomodoroController controller;

  const MainShell({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final screens = [
          HomeScreen(controller: controller),
          PlansScreen(controller: controller),
          HistoryScreen(controller: controller),
          SettingsScreen(controller: controller),
        ];

        return Scaffold(
          body: IndexedStack(
            index: controller.currentTabIndex,
            children: screens,
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: NavigationBar(
              selectedIndex: controller.currentTabIndex,
              onDestinationSelected: controller.setTabIndex,
              backgroundColor: AppColors.surface,
              indicatorColor: AppColors.primaryLight,
              elevation: 0,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.checklist_rounded),
                  selectedIcon: Icon(Icons.checklist_rounded, color: AppColors.primary),
                  label: 'Plans',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bar_chart_rounded),
                  selectedIcon: Icon(Icons.bar_chart_rounded, color: AppColors.primary),
                  label: 'History',
                ),
                NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings_rounded, color: AppColors.primary),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
