import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../models/focus_plan.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_header.dart';
import '../widgets/status_badge.dart';
import 'create_plan_screen.dart';
import 'prepare_focus_screen.dart';

class PlansScreen extends StatelessWidget {
  final TomodoroController controller;

  const PlansScreen({super.key, required this.controller});

  Future<void> _confirmDelete(BuildContext context, FocusPlan plan) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus rencana?'),
        content: Text('"${plan.title}" akan dihapus. Riwayat sesi tetap tersimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    final deleted = controller.deletePlan(plan.id);
    if (!deleted && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rencana sedang dipakai sesi aktif.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final plans = controller.plans;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BrandHeader(
                  trailing: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CreatePlanScreen(controller: controller),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Baru', style: TextStyle(fontSize: 13.5)),
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'My Plans',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${plans.length} rencana fokus tersedia',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: plans.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada rencana. Ketuk "Baru" untuk membuat.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: plans.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (context, index) {
                final plan = plans[index];
                final isSelected = controller.activePlan?.id == plan.id;

                return _PlanCard(
                  plan: plan,
                  isSelected: isSelected,
                  onStart: () {
                    controller.selectPlan(plan.id);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PrepareFocusScreen(
                          controller: controller,
                          plan: plan,
                        ),
                      ),
                    );
                  },
                  onEdit: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => CreatePlanScreen(
                          controller: controller,
                          existingPlan: plan,
                        ),
                      ),
                    );
                  },
                  onDelete: () => _confirmDelete(context, plan),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final FocusPlan plan;
  final bool isSelected;
  final VoidCallback onStart;
  final VoidCallback onEdit;
  final VoidCallback? onDelete;

  const _PlanCard({
    required this.plan,
    required this.isSelected,
    required this.onStart,
    required this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.6) : AppColors.border,
          width: isSelected ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(
                label: plan.category,
                color: AppColors.primary,
                backgroundColor: AppColors.primaryLight,
              ),
              const SizedBox(width: 8),
              if (plan.physicalFocusEnabled)
                StatusBadge(
                  label: plan.locationName,
                  icon: Icons.location_on_outlined,
                ),
              const Spacer(),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 20),
                color: AppColors.textSecondary,
                visualDensity: VisualDensity.compact,
                tooltip: 'Edit Plan',
              ),
              if (onDelete != null)
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline_rounded, size: 20),
                  color: AppColors.textMuted,
                  visualDensity: VisualDensity.compact,
                  tooltip: 'Hapus Plan',
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            plan.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          if (plan.notes.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              plan.notes,
              style: const TextStyle(
                fontSize: 13.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${plan.focusMinutes} mnt fokus • ${plan.breakMinutes} mnt jeda • ${plan.totalSessions} sesi',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: onStart,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Start', style: TextStyle(fontSize: 13.5)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
