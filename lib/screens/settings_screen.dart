import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_header.dart';

class SettingsScreen extends StatelessWidget {
  final TomodoroController controller;

  const SettingsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BrandHeader(),
            const SizedBox(height: 18),
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Sesuaikan preferensi sesi dan notifikasi',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 20),
            _SettingsSection(
              title: 'Preferensi Sesi',
              children: [
                SwitchListTile(
                  title: const Text(
                    'Mulai Istirahat Otomatis',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: const Text(
                    'Lanjut ke break setelah timer fokus selesai',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  activeThumbColor: AppColors.secondary,
                  value: controller.autoStartBreak,
                  onChanged: controller.toggleAutoStartBreak,
                ),
                const Divider(height: 1, color: AppColors.border),
                SwitchListTile(
                  title: const Text(
                    'Physical Focus Default',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: const Text(
                    'Aktifkan zona lokasi pada plan baru',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  activeThumbColor: AppColors.secondary,
                  value: controller.physicalFocusDefault,
                  onChanged: controller.togglePhysicalFocusDefault,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: 'Notifikasi & Suara',
              children: [
                SwitchListTile(
                  title: const Text(
                    'Suara Pengingat',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: const Text(
                    'Bunyi bel lembut saat sesi berakhir',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  activeThumbColor: AppColors.primary,
                  value: controller.soundEnabled,
                  onChanged: controller.toggleSound,
                ),
                const Divider(height: 1, color: AppColors.border),
                SwitchListTile(
                  title: const Text(
                    'Getaran (Haptic)',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: const Text(
                    'Getar ringan saat transisi fokus/istirahat',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  activeThumbColor: AppColors.primary,
                  value: controller.vibrationEnabled,
                  onChanged: controller.toggleVibration,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SettingsSection(
              title: 'Tentang Aplikasi',
              children: [
                ListTile(
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.info_outline_rounded, color: AppColors.primary),
                  ),
                  title: const Text(
                    'Tomodoro Mobile',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  ),
                  subtitle: const Text(
                    'Versi 1.0.0 • Personalized Pomodoro',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Tomodoro v1.0.0 - Mobile Focus App'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}
