import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_timer_ring.dart';
import '../widgets/session_confirm_dialog.dart';
import '../widgets/status_badge.dart';
import 'break_timer_screen.dart';

class FocusTimerScreen extends StatelessWidget {
  final TomodoroController controller;

  const FocusTimerScreen({super.key, required this.controller});

  Future<void> _handleFinishEarly(BuildContext context) async {
    final confirmed = await showSessionConfirmDialog(
      context,
      planTitle: controller.activePlan.title,
      remainingTime: controller.formattedTime,
    );
    if (confirmed == true && context.mounted) {
      controller.completeSessionEarly(markAsCompleted: true);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final plan = controller.activePlan;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Focus Timer'),
            leading: IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: () => _handleFinishEarly(context),
            ),
            actions: [
              TextButton.icon(
                onPressed: () {
                  controller.startBreakSession();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => BreakTimerScreen(controller: controller),
                    ),
                  );
                },
                icon: const Icon(Icons.coffee_outlined, size: 18),
                label: const Text('Break'),
                style: TextButton.styleFrom(foregroundColor: AppColors.secondary),
              ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                children: [
                  StatusBadge(
                    label:
                        'Sesi ${controller.currentSessionNumber} dari ${plan.totalSessions}',
                    color: AppColors.primary,
                    backgroundColor: AppColors.primaryLight,
                    icon: Icons.local_fire_department_rounded,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    plan.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.4,
                    ),
                  ),
                  if (plan.physicalFocusEnabled) ...[
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          size: 15,
                          color: AppColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${plan.locationName} (${plan.radiusMeters}m)',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 36),
                  CircularTimerRing(
                    progress: controller.progress,
                    timeText: controller.formattedTime,
                    statusLabel: controller.isRunning ? 'Sedang Fokus' : 'Dijeda',
                    ringColor: AppColors.primary,
                    size: 260,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.togglePause,
                      icon: Icon(
                        controller.isRunning
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 24,
                      ),
                      label: Text(controller.isRunning ? 'Pause' : 'Resume'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: controller.resetTimer,
                          icon: const Icon(Icons.refresh_rounded, size: 19),
                          label: const Text('Reset'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _handleFinishEarly(context),
                          icon: const Icon(Icons.check_rounded, size: 19),
                          label: const Text('Selesai'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
