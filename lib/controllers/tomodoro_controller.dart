import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/focus_plan.dart';
import '../models/session_history.dart';

class TomodoroController extends ChangeNotifier {
  final List<FocusPlan> _plans = [
    const FocusPlan(
      id: '1',
      title: 'Belajar Flutter',
      category: 'Pemrograman',
      notes: 'State management & custom widget',
      focusMinutes: 35,
      breakMinutes: 7,
      totalSessions: 4,
      physicalFocusEnabled: true,
      locationName: 'Meja Belajar',
      radiusMeters: 50,
    ),
    const FocusPlan(
      id: '2',
      title: 'Latihan Dart',
      category: 'Coding',
      notes: 'Async, Future, dan Stream',
      focusMinutes: 25,
      breakMinutes: 5,
      totalSessions: 3,
      physicalFocusEnabled: true,
      locationName: 'Perpustakaan',
      radiusMeters: 100,
    ),
    const FocusPlan(
      id: '3',
      title: 'Desain UI/UX',
      category: 'Desain',
      notes: 'Wireframe & prototipe aplikasi mobile',
      focusMinutes: 45,
      breakMinutes: 10,
      totalSessions: 2,
      physicalFocusEnabled: false,
      locationName: 'Studio Kerja',
      radiusMeters: 30,
    ),
  ];

  final List<SessionHistory> _history = [
    SessionHistory(
      id: 'h1',
      planTitle: 'Belajar Flutter',
      category: 'Pemrograman',
      durationMinutes: 70,
      sessionsCompleted: 2,
      completedAt: DateTime.now().subtract(const Duration(hours: 3)),
      status: 'Selesai',
      physicalFocusVerified: true,
    ),
    SessionHistory(
      id: 'h2',
      planTitle: 'Latihan Dart',
      category: 'Coding',
      durationMinutes: 52,
      sessionsCompleted: 2,
      completedAt: DateTime.now().subtract(const Duration(days: 1)),
      status: 'Selesai',
      physicalFocusVerified: true,
    ),
  ];

  int _currentTabIndex = 0;
  String _selectedPlanId = '1';

  // Timer state
  Timer? _timer;
  int _remainingSeconds = 35 * 60;
  int _totalSeconds = 35 * 60;
  int _currentSessionNumber = 1;
  bool _isRunning = false;
  bool _isBreakMode = false;

  // Settings state
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _autoStartBreak = true;
  bool _physicalFocusDefault = true;

  // Getters
  List<FocusPlan> get plans => List.unmodifiable(_plans);
  List<SessionHistory> get history => List.unmodifiable(_history);
  int get currentTabIndex => _currentTabIndex;
  FocusPlan get activePlan =>
      _plans.firstWhere((p) => p.id == _selectedPlanId, orElse: () => _plans.first);

  int get remainingSeconds => _remainingSeconds;
  int get totalSeconds => _totalSeconds;
  int get currentSessionNumber => _currentSessionNumber;
  bool get isRunning => _isRunning;
  bool get isBreakMode => _isBreakMode;

  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get autoStartBreak => _autoStartBreak;
  bool get physicalFocusDefault => _physicalFocusDefault;

  double get progress {
    if (_totalSeconds <= 0) return 0;
    return 1.0 - (_remainingSeconds / _totalSeconds);
  }

  String get formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  int get totalFocusMinutes =>
      _history.fold(0, (sum, item) => sum + item.durationMinutes);

  int get totalCompletedSessions => _history.length;

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  void selectPlan(String id) {
    _selectedPlanId = id;
    notifyListeners();
  }

  void addPlan(FocusPlan plan) {
    _plans.insert(0, plan);
    _selectedPlanId = plan.id;
    notifyListeners();
  }

  void updatePlan(FocusPlan updated) {
    final index = _plans.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      _plans[index] = updated;
      notifyListeners();
    }
  }

  void deletePlan(String id) {
    if (_plans.length <= 1) return;
    _plans.removeWhere((p) => p.id == id);
    if (_selectedPlanId == id) {
      _selectedPlanId = _plans.first.id;
    }
    notifyListeners();
  }

  void updatePlanLocation(String id, {String? locationName, int? radiusMeters, bool? enabled}) {
    final index = _plans.indexWhere((p) => p.id == id);
    if (index != -1) {
      _plans[index] = _plans[index].copyWith(
        locationName: locationName,
        radiusMeters: radiusMeters,
        physicalFocusEnabled: enabled,
      );
      notifyListeners();
    }
  }

  void startFocusSession(FocusPlan plan) {
    _selectedPlanId = plan.id;
    _isBreakMode = false;
    _currentSessionNumber = 1;
    _totalSeconds = plan.focusMinutes * 60;
    _remainingSeconds = _totalSeconds;
    _startTicker();
    notifyListeners();
  }

  void startBreakSession() {
    _isBreakMode = true;
    _totalSeconds = activePlan.breakMinutes * 60;
    _remainingSeconds = _totalSeconds;
    _startTicker();
    notifyListeners();
  }

  void continueNextFocus() {
    _isBreakMode = false;
    if (_currentSessionNumber < activePlan.totalSessions) {
      _currentSessionNumber++;
    }
    _totalSeconds = activePlan.focusMinutes * 60;
    _remainingSeconds = _totalSeconds;
    _startTicker();
    notifyListeners();
  }

  void togglePause() {
    if (_isRunning) {
      _timer?.cancel();
      _isRunning = false;
    } else {
      _startTicker();
    }
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _isRunning = false;
    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  void completeSessionEarly({bool markAsCompleted = true}) {
    _timer?.cancel();
    _isRunning = false;
    final elapsedSeconds = _totalSeconds - _remainingSeconds;
    final elapsedMinutes = (elapsedSeconds / 60).ceil().clamp(1, activePlan.focusMinutes);

    _history.insert(
      0,
      SessionHistory(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        planTitle: activePlan.title,
        category: activePlan.category,
        durationMinutes: markAsCompleted ? activePlan.focusMinutes : elapsedMinutes,
        sessionsCompleted: _currentSessionNumber,
        completedAt: DateTime.now(),
        status: markAsCompleted ? 'Selesai' : 'Dihentikan',
        physicalFocusVerified: activePlan.physicalFocusEnabled,
      ),
    );
    notifyListeners();
  }

  void _startTicker() {
    _timer?.cancel();
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        notifyListeners();
      } else {
        timer.cancel();
        _isRunning = false;
        notifyListeners();
      }
    });
  }

  // Settings toggles
  void toggleSound(bool value) {
    _soundEnabled = value;
    notifyListeners();
  }

  void toggleVibration(bool value) {
    _vibrationEnabled = value;
    notifyListeners();
  }

  void toggleAutoStartBreak(bool value) {
    _autoStartBreak = value;
    notifyListeners();
  }

  void togglePhysicalFocusDefault(bool value) {
    _physicalFocusDefault = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
