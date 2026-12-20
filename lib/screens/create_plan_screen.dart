import 'package:flutter/material.dart';
import '../controllers/tomodoro_controller.dart';
import '../models/focus_plan.dart';
import '../theme/app_theme.dart';

class CreatePlanScreen extends StatefulWidget {
  final TomodoroController controller;
  final FocusPlan? existingPlan;

  const CreatePlanScreen({
    super.key,
    required this.controller,
    this.existingPlan,
  });

  @override
  State<CreatePlanScreen> createState() => _CreatePlanScreenState();
}

class _CreatePlanScreenState extends State<CreatePlanScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _categoryController;
  late final TextEditingController _notesController;
  late final TextEditingController _locationController;

  late int _focusMinutes;
  late int _breakMinutes;
  late int _totalSessions;
  late bool _physicalFocusEnabled;

  bool get _isEditing => widget.existingPlan != null;

  @override
  void initState() {
    super.initState();
    final plan = widget.existingPlan;
    _titleController = TextEditingController(text: plan?.title ?? '');
    _categoryController = TextEditingController(text: plan?.category ?? 'Belajar');
    _notesController = TextEditingController(text: plan?.notes ?? '');
    _locationController = TextEditingController(text: plan?.locationName ?? 'Meja Belajar');
    _focusMinutes = plan?.focusMinutes ?? 25;
    _breakMinutes = plan?.breakMinutes ?? 5;
    _totalSessions = plan?.totalSessions ?? 4;
    _physicalFocusEnabled = plan?.physicalFocusEnabled ?? widget.controller.physicalFocusDefault;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _categoryController.dispose();
    _notesController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _savePlan() {
    if (!_formKey.currentState!.validate()) return;

    final plan = FocusPlan(
      id: widget.existingPlan?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      category: _categoryController.text.trim().isEmpty
          ? 'Umum'
          : _categoryController.text.trim(),
      notes: _notesController.text.trim(),
      focusMinutes: _focusMinutes,
      breakMinutes: _breakMinutes,
      totalSessions: _totalSessions,
      physicalFocusEnabled: _physicalFocusEnabled,
      locationName: _locationController.text.trim().isEmpty
          ? 'Meja Belajar'
          : _locationController.text.trim(),
      radiusMeters: widget.existingPlan?.radiusMeters ?? 50,
    );

    if (_isEditing) {
      widget.controller.updatePlan(plan);
    } else {
      widget.controller.addPlan(plan);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Plan' : 'Create Plan'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Detail Rencana',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Nama / Judul Plan',
                          hintText: 'Contoh: Belajar Flutter',
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Judul plan tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _categoryController,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          hintText: 'Contoh: Pemrograman, Kuliah, Kerja',
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _notesController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Catatan (Opsional)',
                          hintText: 'Target atau materi yang ingin diselesaikan',
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Pengaturan Durasi & Sesi',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _SliderCard(
                        label: 'Durasi Fokus',
                        valueText: '$_focusMinutes menit',
                        value: _focusMinutes.toDouble(),
                        min: 10,
                        max: 60,
                        divisions: 10,
                        onChanged: (v) => setState(() => _focusMinutes = v.round()),
                      ),
                      const SizedBox(height: 12),
                      _SliderCard(
                        label: 'Durasi Istirahat',
                        valueText: '$_breakMinutes menit',
                        value: _breakMinutes.toDouble(),
                        min: 3,
                        max: 20,
                        divisions: 17,
                        activeColor: AppColors.secondary,
                        onChanged: (v) => setState(() => _breakMinutes = v.round()),
                      ),
                      const SizedBox(height: 12),
                      _SliderCard(
                        label: 'Jumlah Sesi',
                        valueText: '$_totalSessions sesi',
                        value: _totalSessions.toDouble(),
                        min: 1,
                        max: 8,
                        divisions: 7,
                        onChanged: (v) => setState(() => _totalSessions = v.round()),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text(
                                'Physical Focus',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              subtitle: const Text(
                                'Tandai lokasi fisik saat sesi berlangsung',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              activeThumbColor: AppColors.secondary,
                              value: _physicalFocusEnabled,
                              onChanged: (v) => setState(() => _physicalFocusEnabled = v),
                            ),
                            if (_physicalFocusEnabled) ...[
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: _locationController,
                                decoration: const InputDecoration(
                                  labelText: 'Nama Lokasi Fokus',
                                  prefixIcon: Icon(Icons.location_on_outlined),
                                ),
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
                  child: ElevatedButton(
                    onPressed: _savePlan,
                    child: Text(_isEditing ? 'Simpan Perubahan' : 'Save Plan'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SliderCard extends StatelessWidget {
  final String label;
  final String valueText;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final Color activeColor;
  final ValueChanged<double> onChanged;

  const _SliderCard({
    required this.label,
    required this.valueText,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    this.activeColor = AppColors.primary,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                valueText,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: activeColor,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            activeColor: activeColor,
            inactiveColor: AppColors.surfaceWarm,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
