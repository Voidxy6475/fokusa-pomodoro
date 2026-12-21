import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationPermissionResult {
  final bool isGranted;
  final bool isServiceEnabled;
  final bool isBackgroundGranted;
  final String? message;

  const LocationPermissionResult({
    required this.isGranted,
    required this.isServiceEnabled,
    this.isBackgroundGranted = false,
    this.message,
  });
}

class LocationUpdate {
  final double latitude;
  final double longitude;
  final double distanceMeters;
  final bool isInRange;
  final DateTime timestamp;

  const LocationUpdate({
    required this.latitude,
    required this.longitude,
    required this.distanceMeters,
    required this.isInRange,
    required this.timestamp,
  });
}

/// Service GPS & Geofencing untuk memantau area fokus pengguna.
/// Radius fokus default adalah 50.0 meter.
class LocationService {
  /// Konstanta radius fokus default (meter).
  static const double focusRadiusMeters = 50.0;

  double? _centerLat;
  double? _centerLng;
  StreamSubscription<Position>? _positionSubscription;
  StreamSubscription<ServiceStatus>? _serviceStatusSubscription;
  double? _lastDistanceMeters;
  Position? _lastPosition;

  double? get centerLat => _centerLat;
  double? get centerLng => _centerLng;
  double? get lastDistanceMeters => _lastDistanceMeters;
  Position? get lastPosition => _lastPosition;
  bool get hasCenterPoint => _centerLat != null && _centerLng != null;
  bool get isMonitoring => _positionSubscription != null;

  /// Cek service GPS aktif dan minta izin lokasi (termasuk background bila tersedia).
  Future<LocationPermissionResult> ensurePermissions() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return const LocationPermissionResult(
        isGranted: false,
        isServiceEnabled: false,
        message: 'Layanan GPS tidak aktif. Aktifkan lokasi terlebih dahulu.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      return const LocationPermissionResult(
        isGranted: false,
        isServiceEnabled: true,
        message: 'Izin lokasi ditolak.',
      );
    }

    if (permission == LocationPermission.deniedForever) {
      return const LocationPermissionResult(
        isGranted: false,
        isServiceEnabled: true,
        message:
            'Izin lokasi ditolak permanen. Buka Pengaturan aplikasi untuk mengaktifkannya.',
      );
    }

    final isBackgroundGranted = permission == LocationPermission.always;
    return LocationPermissionResult(
      isGranted: true,
      isServiceEnabled: true,
      isBackgroundGranted: isBackgroundGranted,
      message: isBackgroundGranted
          ? null
          : 'Untuk pemantauan maksimal di background, izinkan lokasi "Sepanjang waktu".',
    );
  }

  /// Ambil koordinat saat ini dan simpan sebagai titik pusat area fokus.
  Future<Position?> captureCenterPoint() async {
    final permissionResult = await ensurePermissions();
    if (!permissionResult.isGranted) {
      return null;
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
    _centerLat = position.latitude;
    _centerLng = position.longitude;
    _lastPosition = position;
    _lastDistanceMeters = 0.0;
    return position;
  }

  /// Set titik pusat secara manual (berguna untuk testing atau koordinat tersimpan).
  void setCenterPoint(double lat, double lng) {
    _centerLat = lat;
    _centerLng = lng;
  }

  /// Hitung jarak real-time (meter) dari titik pusat area fokus.
  double calculateDistanceFromCenter(double currentLat, double currentLng) {
    if (_centerLat == null || _centerLng == null) return 0.0;
    return Geolocator.distanceBetween(
      _centerLat!,
      _centerLng!,
      currentLat,
      currentLng,
    );
  }

  /// Cek apakah jarak berada dalam area fokus (<= radius).
  bool isWithinFocusRadius(
    double distanceMeters, {
    double radiusMeters = focusRadiusMeters,
  }) {
    return distanceMeters <= radiusMeters;
  }

  /// Mulai memantau lokasi dan status GPS secara kontinu (termasuk di background pada Android).
  Future<void> startMonitoring({
    required void Function(LocationUpdate update) onUpdate,
    void Function(ServiceStatus status)? onServiceStatusChanged,
    void Function(Object error)? onError,
    double radiusMeters = focusRadiusMeters,
    String notificationTitle = 'Fokusa Pomodoro Aktif',
    String notificationText =
        'Memantau area fokus Anda agar tetap dalam radius 50 meter.',
  }) async {
    await stopMonitoring();

    final LocationSettings locationSettings;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      locationSettings = AndroidSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 2,
        intervalDuration: const Duration(seconds: 3),
        foregroundNotificationConfig: ForegroundNotificationConfig(
          notificationTitle: notificationTitle,
          notificationText: notificationText,
          enableWakeLock: true,
        ),
      );
    } else {
      locationSettings = const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 2,
      );
    }

    if (onServiceStatusChanged != null) {
      _serviceStatusSubscription = Geolocator.getServiceStatusStream().listen(
        onServiceStatusChanged,
        onError: onError,
        cancelOnError: false,
      );
    }

    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: locationSettings,
    ).listen(
      (position) {
        _lastPosition = position;
        final distance = calculateDistanceFromCenter(
          position.latitude,
          position.longitude,
        );
        _lastDistanceMeters = distance;
        onUpdate(
          LocationUpdate(
            latitude: position.latitude,
            longitude: position.longitude,
            distanceMeters: distance,
            isInRange: isWithinFocusRadius(distance, radiusMeters: radiusMeters),
            timestamp: DateTime.now(),
          ),
        );
      },
      onError: onError,
      cancelOnError: false,
    );
  }

  /// Ambil posisi saat ini untuk pengecekan ulang terhadap titik pusat.
  Future<Position?> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
      ),
    );
    _lastPosition = position;
    _lastDistanceMeters = calculateDistanceFromCenter(
      position.latitude,
      position.longitude,
    );
    return position;
  }

  /// Buka halaman pengaturan lokasi perangkat.
  Future<bool> openLocationSettings() {
    return Geolocator.openLocationSettings();
  }

  /// Hentikan pemantauan lokasi dan status GPS.
  Future<void> stopMonitoring() async {
    await _positionSubscription?.cancel();
    _positionSubscription = null;
    await _serviceStatusSubscription?.cancel();
    _serviceStatusSubscription = null;
  }

  /// Bersihkan titik pusat dan jarak terakhir.
  void clearCenterPoint() {
    _centerLat = null;
    _centerLng = null;
    _lastDistanceMeters = null;
    _lastPosition = null;
  }

  Future<void> dispose() async {
    await stopMonitoring();
  }
}
