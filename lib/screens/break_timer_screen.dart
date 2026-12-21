import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/circular_timer_ring.dart';
import '../widgets/status_badge.dart';
import 'focus_timer_screen.dart';

class BreakTimerScreen extends StatelessWidget {
  final TomodoroController controller;

  const BreakTimerScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Break Timer'),
            automaticallyImplyLeading: false,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
              child: Column(
                children: [
                  const StatusBadge(
                    label: 'Waktu Istirahat',
                    color: AppColors.secondary,
                    backgroundColor: AppColors.secondaryLight,
                    icon: Icons.coffee_rounded,
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Tarik napas sejenak',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Istirahatkan mata dan regangkan badan sebelum sesi berikutnya.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 36),
                  CircularTimerRing(
                    progress: controller.progress,
                    timeText: controller.formattedTime,
                    statusLabel: controller.isRunning ? 'Istirahat' : 'Dijeda',
                    ringColor: AppColors.secondary,
                    size: 260,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        controller.skipPhase();
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) =>
                                FocusTimerScreen(controller: controller),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                      ),
                      icon: const Icon(Icons.play_arrow_rounded, size: 22),
                      label: const Text('Continue Focus'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: controller.togglePause,
                          child: Text(controller.isRunning ? 'Pause' : 'Resume'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () async {
                            await controller.endSession(status: 'Selesai');
                            if (context.mounted) {
                              Navigator.of(context).pop();
                            }
                          },
                          child: const Text('End Session'),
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
