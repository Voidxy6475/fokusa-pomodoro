import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import '../models/focus_plan.dart';
import '../models/session_history.dart';
import '../repositories/settings_repository.dart';
import '../services/database_bridge.dart';
import '../services/location_service.dart';

class TomodoroController extends ChangeNotifier {
  final LocationService _locationService;

  final DatabaseBridge? _bridge;

  TomodoroController({LocationService? locationService, DatabaseBridge? bridge})
      : _locationService = locationService ?? LocationService(),
        _bridge = bridge {
    _bridge?.attach(this);
    _bridge?.onSaved = _refreshStats;
  }

  // ===========================================================================
  // Callback / Hook untuk Integrasi Database Drift (Anggota 3)
  // ===========================================================================
  void Function(FocusPlan plan, DateTime startTime)? onSessionStarted;
  void Function(double lat, double lng, DateTime timestamp)?
      onFocusLocationCaptured;
  void Function(
    DateTime startTime,
    double distanceMeters,
    double lat,
    double lng,
    String reason,
  )? onInterruptionStarted;
  void Function(DateTime returnTime, Duration interruptionDuration)?
      onInterruptionEnded;
  void Function({
    required FocusPlan plan,
    required Duration actualFocusDuration,
    required Duration actualBreakDuration,
    required int interruptionCount,
    required int sessionsCompleted,
    required String status,
  })? onSessionCompleted;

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
      radiusMeters: 50,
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
      radiusMeters: 50,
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

  // Timer Engine state (berbasis DateTime.now() agar akurat di background)
  Timer? _timer;
  DateTime? _phaseEndTime;
  DateTime? _phaseSegmentStartTime;
  int _remainingSeconds = 35 * 60;
  int _totalSeconds = 35 * 60;
  int _currentSessionNumber = 1;
  bool _isRunning = false;
  bool _isBreakMode = false;
  bool _isSessionActive = false;
  bool _isAllSessionsCompleted = false;

  // Akumulasi durasi aktual
  Duration _actualFocusDuration = Duration.zero;
  Duration _actualBreakDuration = Duration.zero;

  // GPS & Geofencing state (radius 50 meter)
  double _currentDistanceMeters = 0.0;
  bool _isInRange = true;
  bool _isPausedOutOfRange = false;
  bool _isGpsDisabled = false;
  bool _isBackInRange = false;
  bool _isLocationReady = false;
  String? _locationStatusMessage;
  int _interruptionCount = 0;
  DateTime? _currentInterruptionStart;

  // Settings state
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _autoStartBreak = true;
  bool _physicalFocusDefault = true;

  // Getters
  LocationService get locationService => _locationService;
  List<FocusPlan> get plans => List.unmodifiable(_plans);
  List<SessionHistory> get history => List.unmodifiable(_history);
  int get currentTabIndex => _currentTabIndex;
  FocusPlan get activePlan => _plans.firstWhere(
        (p) => p.id == _selectedPlanId,
        orElse: () => _plans.first,
      );

  int get remainingSeconds => _remainingSeconds;
  int get totalSeconds => _totalSeconds;
  int get currentSessionNumber => _currentSessionNumber;
  bool get isRunning => _isRunning;
  bool get isBreakMode => _isBreakMode;
  bool get isSessionActive => _isSessionActive;
  bool get isAllSessionsCompleted => _isAllSessionsCompleted;

  Duration get actualFocusDuration => _actualFocusDuration;
  Duration get actualBreakDuration => _actualBreakDuration;

  double get currentDistanceMeters => _currentDistanceMeters;
  bool get isInRange => _isInRange;
  bool get isPausedOutOfRange => _isPausedOutOfRange;
  bool get isGpsDisabled => _isGpsDisabled;
  bool get isBackInRange => _isBackInRange;
  bool get isLocationReady => _isLocationReady;
  String? get locationStatusMessage => _locationStatusMessage;
  int get interruptionCount => _interruptionCount;
  double get activeRadiusMeters => LocationService.focusRadiusMeters;

  /// Tombol Resume terkunci saat keluar area fokus atau GPS dimatikan.
  bool get canResume => !_isPausedOutOfRange && !_isGpsDisabled;

  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get autoStartBreak => _autoStartBreak;
  bool get physicalFocusDefault => _physicalFocusDefault;

  double get progress {
    if (_totalSeconds <= 0) return 0;
    return (1.0 - (_remainingSeconds / _totalSeconds)).clamp(0.0, 1.0);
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
    _persist((b) => b.plans.upsert(plan));
    notifyListeners();
  }

  void updatePlan(FocusPlan updated) {
    final index = _plans.indexWhere((p) => p.id == updated.id);
    if (index != -1) {
      _plans[index] = updated;
      _persist((b) => b.plans.upsert(updated));
      notifyListeners();
    }
  }

  void deletePlan(String id) {
    if (_plans.length <= 1) return;
    _plans.removeWhere((p) => p.id == id);
    _persist((b) => b.plans.delete(id));
    if (_selectedPlanId == id) {
      _selectedPlanId = _plans.first.id;
    }
    notifyListeners();
  }

  void updatePlanLocation(
    String id, {
    String? locationName,
    int? radiusMeters,
    bool? enabled,
  }) {
    final index = _plans.indexWhere((p) => p.id == id);
    if (index != -1) {
      _plans[index] = _plans[index].copyWith(
        locationName: locationName,
        radiusMeters: radiusMeters,
        physicalFocusEnabled: enabled,
      );
      final saved = _plans[index];
      _persist((b) => b.plans.upsert(saved));
      notifyListeners();
    }
  }

  // ===========================================================================
  // Timer Engine & Session Management
  // ===========================================================================

  /// Memulai sesi Pomodoro baru dari activePlan (atau plan yang diberikan).
  Future<void> startSession([FocusPlan? plan]) async {
    final targetPlan = plan ?? activePlan;
    _selectedPlanId = targetPlan.id;
    onSessionStarted?.call(targetPlan, DateTime.now());
    _isBreakMode = false;
    _isSessionActive = true;
    _isAllSessionsCompleted = false;
    _currentSessionNumber = 1;
    _actualFocusDuration = Duration.zero;
    _actualBreakDuration = Duration.zero;
    _interruptionCount = 0;
    _currentInterruptionStart = null;
    _isPausedOutOfRange = false;
    _isGpsDisabled = false;
    _isBackInRange = false;
    _isInRange = true;
    _currentDistanceMeters = 0.0;
    _locationStatusMessage = null;

    _totalSeconds = targetPlan.focusMinutes * 60;
    _remainingSeconds = _totalSeconds;

    if (targetPlan.physicalFocusEnabled) {
      await _initLocationAndStartMonitoring();
    } else {
      await _locationService.stopMonitoring();
      _isLocationReady = false;
    }

    _startTicker();
    notifyListeners();
  }

  /// Alias untuk kompatibilitas dengan layar yang sudah dibuat Anggota 1.
  Future<void> startFocusSession(FocusPlan plan) => startSession(plan);

  void startBreakSession() {
    _commitElapsedSegment();
    _isBreakMode = true;
    _isPausedOutOfRange = false;
    _isGpsDisabled = false;
    _isBackInRange = false;
    _locationService.stopMonitoring();
    _totalSeconds = activePlan.breakMinutes * 60;
    _remainingSeconds = _totalSeconds;
    _startTicker();
    notifyListeners();
  }

  void continueNextFocus() {
    _commitElapsedSegment();
    _isBreakMode = false;
    if (_currentSessionNumber < activePlan.totalSessions) {
      _currentSessionNumber++;
    }
    _isPausedOutOfRange = false;
    _isGpsDisabled = false;
    _isBackInRange = false;
    _totalSeconds = activePlan.focusMinutes * 60;
    _remainingSeconds = _totalSeconds;
    if (activePlan.physicalFocusEnabled) {
      _startLocationMonitoring();
    }
    _startTicker();
    notifyListeners();
  }

  /// Menjeda timer secara manual.
  void pauseTimer() {
    if (!_isRunning) return;
    _syncRemainingFromClock();
    _commitElapsedSegment();
    _timer?.cancel();
    _timer = null;
    _phaseEndTime = null;
    _isRunning = false;
    notifyListeners();
  }

  /// Melanjutkan timer secara manual (ditolak jika di luar radius 50m atau GPS mati).
  void resumeTimer() {
    if (_isRunning) return;
    if (_isPausedOutOfRange || _isGpsDisabled) {
      return;
    }
    if (_isBackInRange) {
      _isBackInRange = false;
    }
    _startTicker();
    notifyListeners();
  }

  void togglePause() {
    if (_isRunning) {
      pauseTimer();
    } else {
      resumeTimer();
    }
  }

  /// Berpindah fase secara manual: Focus -> Break atau Break -> Focus berikutnya.
  void skipPhase() {
    _syncRemainingFromClock();
    _commitElapsedSegment();
    _timer?.cancel();
    _timer = null;
    _phaseEndTime = null;
    _isRunning = false;

    if (!_isBreakMode) {
      if (_currentSessionNumber >= activePlan.totalSessions) {
        endSession(status: 'Selesai');
      } else {
        startBreakSession();
      }
    } else {
      continueNextFocus();
    }
  }

  void resetTimer() {
    _timer?.cancel();
    _timer = null;
    _phaseEndTime = null;
    _phaseSegmentStartTime = null;
    _isRunning = false;
    _isPausedOutOfRange = false;
    _isGpsDisabled = false;
    _isBackInRange = false;
    _remainingSeconds = _totalSeconds;
    notifyListeners();
  }

  /// Mengakhiri seluruh sesi Pomodoro, mencatat durasi aktual & memicu callback DB.
  Future<void> endSession({String status = 'Dihentikan'}) async {
    _syncRemainingFromClock();
    _commitElapsedSegment();
    _timer?.cancel();
    _timer = null;
    _phaseEndTime = null;
    _isRunning = false;
    _isSessionActive = false;

    // Jika sedang dalam interruption saat sesi diakhiri, tutup interruption tersebut.
    if (_currentInterruptionStart != null) {
      final now = DateTime.now();
      final duration = now.difference(_currentInterruptionStart!);
      onInterruptionEnded?.call(now, duration);
      _currentInterruptionStart = null;
    }

    await _locationService.stopMonitoring();
    _isPausedOutOfRange = false;
    _isGpsDisabled = false;
    _isBackInRange = false;

    final focusMinutes = (_actualFocusDuration.inSeconds / 60)
        .round()
        .clamp(0, activePlan.focusMinutes * activePlan.totalSessions);

    _history.insert(
      0,
      SessionHistory(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        planTitle: activePlan.title,
        category: activePlan.category,
        durationMinutes: focusMinutes > 0 ? focusMinutes : 1,
        sessionsCompleted: _currentSessionNumber,
        completedAt: DateTime.now(),
        status: status,
        physicalFocusVerified:
            activePlan.physicalFocusEnabled && _interruptionCount == 0,
      ),
    );

    onSessionCompleted?.call(
      plan: activePlan,
      actualFocusDuration: _actualFocusDuration,
      actualBreakDuration: _actualBreakDuration,
      interruptionCount: _interruptionCount,
      sessionsCompleted: _currentSessionNumber,
      status: status,
    );

    notifyListeners();
  }

  /// Alias untuk kompatibilitas layar Anggota 1.
  Future<void> completeSessionEarly({bool markAsCompleted = true}) {
    return endSession(status: markAsCompleted ? 'Selesai' : 'Dihentikan');
  }

  void _startTicker() {
    _timer?.cancel();
    final now = DateTime.now();
    _phaseSegmentStartTime = now;
    _phaseEndTime = now.add(Duration(seconds: _remainingSeconds));
    _isRunning = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _syncRemainingFromClock();
      if (_remainingSeconds <= 0) {
        _handlePhaseComplete();
      } else {
        notifyListeners();
      }
    });
  }

  void _syncRemainingFromClock() {
    if (_phaseEndTime == null) return;
    final diff = _phaseEndTime!.difference(DateTime.now()).inSeconds;
    _remainingSeconds = diff > 0 ? diff : 0;
  }

  void _commitElapsedSegment() {
    if (_phaseSegmentStartTime == null) return;
    final elapsed = DateTime.now().difference(_phaseSegmentStartTime!);
    _phaseSegmentStartTime = null;
    if (elapsed.inSeconds <= 0) return;

    if (_isBreakMode) {
      _actualBreakDuration += elapsed;
    } else {
      _actualFocusDuration += elapsed;
    }
  }

  void _handlePhaseComplete() {
    _commitElapsedSegment();
    _timer?.cancel();
    _timer = null;
    _phaseEndTime = null;
    _isRunning = false;

    if (!_isBreakMode) {
      if (_currentSessionNumber >= activePlan.totalSessions) {
        _isAllSessionsCompleted = true;
        endSession(status: 'Selesai');
      } else {
        if (_autoStartBreak) {
          startBreakSession();
        } else {
          _isBreakMode = true;
          _totalSeconds = activePlan.breakMinutes * 60;
          _remainingSeconds = _totalSeconds;
          _locationService.stopMonitoring();
          notifyListeners();
        }
      }
    } else {
      continueNextFocus();
    }
  }

  // ===========================================================================
  // GPS Monitoring & Geofencing (Auto-Pause / Manual Resume)
  // ===========================================================================

  Future<void> _initLocationAndStartMonitoring() async {
    try {
      final position = await _locationService.captureCenterPoint();
      if (position != null) {
        _isLocationReady = true;
        _isInRange = true;
        _currentDistanceMeters = 0.0;
        _locationStatusMessage = 'Titik fokus terkunci (radius 50m)';
        onFocusLocationCaptured?.call(
          position.latitude,
          position.longitude,
          DateTime.now(),
        );
        await _startLocationMonitoring();
      } else {
        _isLocationReady = false;
        _locationStatusMessage =
            'Izin lokasi belum aktif. Timer tetap berjalan tanpa geofencing.';
      }
    } catch (e) {
      _isLocationReady = false;
      _locationStatusMessage = 'Gagal mengambil lokasi GPS.';
      debugPrint('LocationService error: $e');
    }
  }

  Future<void> _startLocationMonitoring() async {
    await _locationService.startMonitoring(
      radiusMeters: LocationService.focusRadiusMeters,
      onUpdate: _handleLocationUpdate,
      onServiceStatusChanged: _handleServiceStatusChanged,
      onError: (error) {
        debugPrint('GPS stream error: $error');
        _locationStatusMessage = 'Sinyal GPS terganggu.';
        notifyListeners();
      },
    );
  }

  Future<void> _handleServiceStatusChanged(ServiceStatus status) async {
    if (_isBreakMode || !_isSessionActive) return;

    if (status == ServiceStatus.disabled) {
      _isGpsDisabled = true;
      _isBackInRange = false;
      _locationStatusMessage =
          'GPS dimatikan. Aktifkan kembali lokasi untuk melanjutkan sesi';

      if (_isRunning) {
        _syncRemainingFromClock();
        _commitElapsedSegment();
        _timer?.cancel();
        _timer = null;
        _phaseEndTime = null;
        _isRunning = false;
      }

      if (_currentInterruptionStart == null) {
        final now = DateTime.now();
        _interruptionCount++;
        _currentInterruptionStart = now;
        final lastPos = _locationService.lastPosition;
        onInterruptionStarted?.call(
          now,
          _currentDistanceMeters,
          lastPos?.latitude ?? 0.0,
          lastPos?.longitude ?? 0.0,
          'gps_disabled',
        );
      }

      notifyListeners();
      return;
    }

    if (status == ServiceStatus.enabled) {
      _isGpsDisabled = false;
      try {
        final position = await _locationService.getCurrentPosition();
        if (position != null) {
          final distance = _locationService.calculateDistanceFromCenter(
            position.latitude,
            position.longitude,
          );
          final inRange = _locationService.isWithinFocusRadius(
            distance,
            radiusMeters: LocationService.focusRadiusMeters,
          );
          _currentDistanceMeters = distance;
          _isInRange = inRange;

          if (inRange) {
            _isPausedOutOfRange = false;
            _isBackInRange = true;
            _locationStatusMessage =
                'GPS aktif & Anda berada di area fokus. Tekan Resume untuk melanjutkan.';
            if (_currentInterruptionStart != null) {
              final now = DateTime.now();
              final duration = now.difference(_currentInterruptionStart!);
              onInterruptionEnded?.call(now, duration);
              _currentInterruptionStart = null;
            }
          } else {
            _isPausedOutOfRange = true;
            _isBackInRange = false;
            _locationStatusMessage =
                'GPS aktif, namun Anda di luar area fokus (${distance.toStringAsFixed(0)}m > 50m).';
          }
        }
      } catch (e) {
        debugPrint('Re-check location after GPS enabled failed: $e');
      }
      notifyListeners();
    }
  }

  void _handleLocationUpdate(LocationUpdate update) {
    _currentDistanceMeters = update.distanceMeters;
    _isInRange = update.isInRange;

    // Hanya berlaku selama fase Focus
    if (_isBreakMode || !_isSessionActive) {
      notifyListeners();
      return;
    }

    if (!update.isInRange && _isRunning && !_isPausedOutOfRange) {
      // AUTO-PAUSE: pengguna keluar dari radius 50 meter
      _syncRemainingFromClock();
      _commitElapsedSegment();
      _timer?.cancel();
      _timer = null;
      _phaseEndTime = null;
      _isRunning = false;
      _isPausedOutOfRange = true;
      _isBackInRange = false;
      _interruptionCount++;
      _currentInterruptionStart = update.timestamp;
      _locationStatusMessage =
          'Anda keluar dari area fokus (${update.distanceMeters.toStringAsFixed(0)}m > 50m). Timer dijeda.';

      onInterruptionStarted?.call(
        update.timestamp,
        update.distanceMeters,
        update.latitude,
        update.longitude,
        'out_of_range',
      );
      notifyListeners();
      return;
    }

    if (update.isInRange && _isPausedOutOfRange) {
      // KEMBALI KE AREA: buka kunci tombol Resume, JANGAN auto-resume
      _isPausedOutOfRange = false;
      _isBackInRange = true;
      _locationStatusMessage =
          'Anda sudah kembali ke area fokus. Tekan Resume untuk melanjutkan.';

      if (_currentInterruptionStart != null) {
        final duration = update.timestamp.difference(_currentInterruptionStart!);
        onInterruptionEnded?.call(update.timestamp, duration);
        _currentInterruptionStart = null;
      }
      notifyListeners();
      return;
    }

    notifyListeners();
  }

  // ===========================================================================
  // Integrasi Database (Anggota 3)
  // ===========================================================================

  List<int> _weeklyFocusMinutes = List<int>.filled(7, 0);

  /// Menit fokus 7 hari terakhir (indeks 6 = hari ini) untuk grafik mingguan.
  List<int> get weeklyFocusMinutes => List.unmodifiable(_weeklyFocusMinutes);

  void _persist(Future<void> Function(DatabaseBridge b) action) {
    final b = _bridge;
    if (b != null) b.enqueue(() => action(b));
  }

  /// Memuat plan, riwayat, dan pengaturan dari database. Panggil sekali
  /// sebelum runApp. Tanpa bridge, data contoh di memori tetap dipakai.
  Future<void> loadFromDatabase() async {
    final b = _bridge;
    if (b == null) return;
    try {
      await b.seedDefaultPlansIfNeeded(List<FocusPlan>.of(_plans));
      final plans = await b.plans.getAll();
      if (plans.isNotEmpty) {
        _plans
          ..clear()
          ..addAll(plans);
        _selectedPlanId = _plans.first.id;
      }
      final prefs = await b.settings.loadPrefs();
      _soundEnabled = prefs.soundEnabled;
      _vibrationEnabled = prefs.vibrationEnabled;
      _autoStartBreak = prefs.autoStartBreak;
      _physicalFocusDefault = prefs.physicalFocusDefault;
      _history
        ..clear()
        ..addAll(await b.sessions.getHistory());
      _weeklyFocusMinutes = await b.sessions.weeklyFocusMinutes();
    } catch (e) {
      debugPrint('Gagal memuat database: $e');
    }
    notifyListeners();
  }

  Future<void> _refreshStats() async {
    final b = _bridge;
    if (b == null) return;
    _weeklyFocusMinutes = await b.sessions.weeklyFocusMinutes();
    notifyListeners();
  }

  // Settings toggles
  void toggleSound(bool value) {
    _soundEnabled = value;
    _persist((b) => b.settings.setBool(SettingKeys.soundEnabled, value));
    notifyListeners();
  }

  void toggleVibration(bool value) {
    _vibrationEnabled = value;
    _persist((b) => b.settings.setBool(SettingKeys.vibrationEnabled, value));
    notifyListeners();
  }

  void toggleAutoStartBreak(bool value) {
    _autoStartBreak = value;
    _persist((b) => b.settings.setBool(SettingKeys.autoStartBreak, value));
    notifyListeners();
  }

  void togglePhysicalFocusDefault(bool value) {
    _physicalFocusDefault = value;
    _persist(
        (b) => b.settings.setBool(SettingKeys.physicalFocusDefault, value));
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _locationService.dispose();
    super.dispose();
  }
}
