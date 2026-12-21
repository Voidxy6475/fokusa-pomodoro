import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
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
      planTitle: controller.sessionPlan.title,
      remainingTime: controller.formattedTime,
    );
    if (confirmed == true && context.mounted) {
      await controller.endSession(status: 'Selesai');
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final plan = controller.sessionPlan;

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
                  controller.skipPhase();
                  if (controller.isBreakMode) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) =>
                            BreakTimerScreen(controller: controller),
                      ),
                    );
                  } else if (!controller.isSessionActive) {
                    Navigator.of(context).pop();
                  }
                },
                icon: const Icon(Icons.coffee_outlined, size: 18),
                label: const Text('Break'),
                style:
                    TextButton.styleFrom(foregroundColor: AppColors.secondary),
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
                        Icon(
                          Icons.location_on_rounded,
                          size: 15,
                          color: controller.isPausedOutOfRange
                              ? Colors.redAccent
                              : AppColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          controller.isLocationReady
                              ? '${plan.locationName} • ${controller.currentDistanceMeters.toStringAsFixed(0)}m / ${controller.activeRadiusMeters.toStringAsFixed(0)}m'
                              : '${plan.locationName} (${plan.radiusMeters}m)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: controller.isPausedOutOfRange
                                ? Colors.redAccent
                                : AppColors.secondary,
                          ),
                        ),
                      ],
                    ),
                    if (controller.isGpsDisabled) ...[
                      const SizedBox(height: 8),
                      const StatusBadge(
                        label:
                            'GPS dimatikan. Aktifkan kembali lokasi untuk melanjutkan sesi',
                        color: Colors.redAccent,
                        backgroundColor: Color(0x1FFF5252),
                        icon: Icons.gps_off_rounded,
                      ),
                      const SizedBox(height: 4),
                      TextButton.icon(
                        onPressed: Geolocator.openLocationSettings,
                        icon: const Icon(Icons.settings_outlined, size: 16),
                        label: const Text('Buka Pengaturan Lokasi'),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.redAccent,
                        ),
                      ),
                    ] else if (controller.isPausedOutOfRange ||
                        controller.isBackInRange) ...[
                      const SizedBox(height: 8),
                      StatusBadge(
                        label: controller.isPausedOutOfRange
                            ? 'Di luar area fokus — Resume terkunci'
                            : 'Kembali di area — Tekan Resume',
                        color: controller.isPausedOutOfRange
                            ? Colors.redAccent
                            : AppColors.secondary,
                        backgroundColor: controller.isPausedOutOfRange
                            ? Colors.redAccent.withValues(alpha: 0.12)
                            : AppColors.secondaryLight,
                        icon: controller.isPausedOutOfRange
                            ? Icons.location_off_rounded
                            : Icons.check_circle_outline_rounded,
                      ),
                    ],
                  ],
                  const SizedBox(height: 36),
                  CircularTimerRing(
                    progress: controller.progress,
                    timeText: controller.formattedTime,
                    statusLabel: controller.isRunning
                        ? 'Sedang Fokus'
                        : controller.isGpsDisabled
                            ? 'GPS Mati'
                            : controller.isPausedOutOfRange
                                ? 'Di Luar Area'
                                : 'Dijeda',
                    ringColor: controller.isGpsDisabled ||
                            controller.isPausedOutOfRange
                        ? Colors.redAccent
                        : AppColors.primary,
                    size: 260,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.isRunning || controller.canResume
                          ? controller.togglePause
                          : null,
                      icon: Icon(
                        controller.isRunning
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 24,
                      ),
                      label: Text(
                        controller.isRunning
                            ? 'Pause'
                            : controller.isGpsDisabled
                                ? 'GPS Mati (Terkunci)'
                                : controller.isPausedOutOfRange
                                    ? 'Di Luar Area (Terkunci)'
                                    : 'Resume',
                      ),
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
