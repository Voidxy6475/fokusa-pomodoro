import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../controllers/tomodoro_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_header.dart';
import 'main_shell.dart';

class OnboardingScreen extends StatefulWidget {
  final TomodoroController controller;

  const OnboardingScreen({super.key, required this.controller});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _selectedApproach = 0;
  bool _locationGranted = false;
  bool _locationBlocked = false;

  @override
  void initState() {
    super.initState();
    _refreshPermission();
  }

  void _applyPermission(LocationPermission permission) {
    if (!mounted) return;
    setState(() {
      _locationGranted = permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse;
      _locationBlocked = permission == LocationPermission.deniedForever;
    });
  }

  Future<void> _refreshPermission() async {
    try {
      _applyPermission(await Geolocator.checkPermission());
    } catch (e) {
      debugPrint('Gagal membaca izin lokasi: $e');
    }
  }

  Future<void> _requestPermission() async {
    try {
      if (_locationBlocked) {
        await Geolocator.openAppSettings();
        return;
      }
      _applyPermission(await Geolocator.requestPermission());
    } catch (e) {
      debugPrint('Gagal meminta izin lokasi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BrandHeader(subtitle: 'Focus & Flow'),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Selamat datang',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Personalized\nPomodoro',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        height: 1.15,
                        letterSpacing: -0.8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Atur ritme belajar dan kerja Anda dengan durasi fleksibel serta dukungan konteks lokasi fisik.',
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),
                    _ApproachCard(
                      icon: Icons.tune_rounded,
                      iconColor: AppColors.primary,
                      iconBg: AppColors.primaryLight,
                      title: 'Fokus Terpersonalisasi',
                      description:
                          'Sesuaikan durasi fokus, istirahat, dan target sesi sesuai energi serta jenis aktivitas Anda.',
                      isSelected: _selectedApproach == 0,
                      onTap: () => setState(() => _selectedApproach = 0),
                    ),
                    const SizedBox(height: 16),
                    _ApproachCard(
                      icon: Icons.location_on_rounded,
                      iconColor: AppColors.secondary,
                      iconBg: AppColors.secondaryLight,
                      title: 'Physical Focus & Konteks Lokasi',
                      description:
                          'Tetapkan zona fokus fisik (seperti meja belajar atau perpustakaan) untuk menjaga konsistensi.',
                      isSelected: _selectedApproach == 1,
                      onTap: () => setState(() => _selectedApproach = 1),
                    ),
                    const SizedBox(height: 16),
                    // Kartu Status Izin Lokasi
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: _locationGranted
                                  ? AppColors.secondaryLight
                                  : AppColors.warningLight,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _locationGranted
                                  ? Icons.location_on_rounded
                                  : Icons.location_off_rounded,
                              color: _locationGranted
                                  ? AppColors.secondary
                                  : AppColors.warning,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Izin Lokasi',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _locationGranted
                                      ? 'Aktif'
                                      : (_locationBlocked
                                          ? 'Diblokir. Buka pengaturan untuk mengaktifkan'
                                          : 'Diperlukan untuk Physical Focus (radius 50 m)'),
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: _locationGranted ? null : _requestPermission,
                            child: Text(
                              _locationGranted
                                  ? 'Aktif'
                                  : (_locationBlocked ? 'Pengaturan' : 'Izinkan'),
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: _locationGranted
                                    ? AppColors.secondary
                                    : AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => MainShell(controller: widget.controller),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Get Started'),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApproachCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _ApproachCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.8 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
