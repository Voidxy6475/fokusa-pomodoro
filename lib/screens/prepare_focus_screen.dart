import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../models/focus_plan.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';
import 'focus_timer_screen.dart';

class PrepareFocusScreen extends StatefulWidget {
  final TomodoroController controller;
  final FocusPlan plan;

  const PrepareFocusScreen({
    super.key,
    required this.controller,
    required this.plan,
  });

  @override
  State<PrepareFocusScreen> createState() => _PrepareFocusScreenState();
}

class _PrepareFocusScreenState extends State<PrepareFocusScreen> {
  late int _radiusMeters;
  late bool _physicalFocusEnabled;
  late String _locationName;

  final List<String> _presetLocations = [
    'Meja Belajar',
    'Perpustakaan',
    'Kafe Tenang',
    'Studio Kerja',
  ];

  @override
  void initState() {
    super.initState();
    _radiusMeters = widget.plan.radiusMeters;
    _physicalFocusEnabled = widget.plan.physicalFocusEnabled;
    _locationName = widget.plan.locationName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prepare Focus Session'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Selected Plan Summary
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              StatusBadge(
                                label: widget.plan.category,
                                color: AppColors.primary,
                                backgroundColor: AppColors.primaryLight,
                              ),
                              Text(
                                '${widget.plan.totalSessions} sesi',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            widget.plan.title,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${widget.plan.focusMinutes} menit fokus • ${widget.plan.breakMinutes} menit istirahat',
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Physical Focus Visual Panel
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Zona Physical Focus',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    'Simulasi area fokus aman (tanpa GPS)',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                              Switch(
                                value: _physicalFocusEnabled,
                                activeThumbColor: AppColors.secondary,
                                onChanged: (val) {
                                  setState(() => _physicalFocusEnabled = val);
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Radar / Map Illustration
                          Container(
                            height: 190,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: _physicalFocusEnabled
                                  ? AppColors.secondaryLight.withValues(alpha: 0.55)
                                  : AppColors.surfaceWarm,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: _physicalFocusEnabled
                                    ? AppColors.secondary.withValues(alpha: 0.3)
                                    : AppColors.border,
                              ),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Outer radius circle
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 70 + (_radiusMeters * 0.7),
                                  height: 70 + (_radiusMeters * 0.7),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: (_physicalFocusEnabled
                                            ? AppColors.secondary
                                            : AppColors.textMuted)
                                        .withValues(alpha: 0.14),
                                    border: Border.all(
                                      color: (_physicalFocusEnabled
                                              ? AppColors.secondary
                                              : AppColors.textMuted)
                                          .withValues(alpha: 0.45),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                                // Center pin
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: _physicalFocusEnabled
                                        ? AppColors.secondary
                                        : AppColors.textMuted,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.12),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.location_on_rounded,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                                Positioned(
                                  bottom: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: AppColors.border),
                                    ),
                                    child: Text(
                                      _physicalFocusEnabled
                                          ? '$_locationName • Radius $_radiusMeters m'
                                          : 'Physical Focus nonaktif',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_physicalFocusEnabled) ...[
                            const SizedBox(height: 16),
                            const Text(
                              'Pilih Lokasi',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _presetLocations.map((loc) {
                                final selected = _locationName == loc;
                                return ChoiceChip(
                                  label: Text(loc),
                                  selected: selected,
                                  selectedColor: AppColors.secondaryLight,
                                  labelStyle: TextStyle(
                                    color: selected
                                        ? AppColors.secondary
                                        : AppColors.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                  onSelected: (_) => setState(() => _locationName = loc),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Radius Zona',
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  '$_radiusMeters meter',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.secondary,
                                  ),
                                ),
                              ],
                            ),
                            Slider(
                              value: _radiusMeters.toDouble(),
                              min: 20,
                              max: 150,
                              divisions: 13,
                              activeColor: AppColors.secondary,
                              inactiveColor: AppColors.surfaceWarm,
                              onChanged: (v) => setState(() => _radiusMeters = v.round()),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    widget.controller.updatePlanLocation(
                      widget.plan.id,
                      locationName: _locationName,
                      radiusMeters: _radiusMeters,
                      enabled: _physicalFocusEnabled,
                    );
                    widget.controller.startFocusSession(
                      widget.plan.copyWith(
                        locationName: _locationName,
                        radiusMeters: _radiusMeters,
                        physicalFocusEnabled: _physicalFocusEnabled,
                      ),
                    );
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => FocusTimerScreen(controller: widget.controller),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_arrow_rounded, size: 22),
                  label: const Text('Start Session'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
