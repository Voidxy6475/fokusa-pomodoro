class FocusPlan {
  final String id;
  final String title;
  final String category;
  final String notes;
  final int focusMinutes;
  final int breakMinutes;
  final int totalSessions;
  final bool physicalFocusEnabled;
  final String locationName;
  final int radiusMeters;
  final bool isCompleted;

  const FocusPlan({
    required this.id,
    required this.title,
    required this.category,
    this.notes = '',
    required this.focusMinutes,
    this.breakMinutes = 5,
    required this.totalSessions,
    this.physicalFocusEnabled = true,
    this.locationName = 'Meja Belajar',
    this.radiusMeters = 50,
    this.isCompleted = false,
  });

  FocusPlan copyWith({
    String? id,
    String? title,
    String? category,
    String? notes,
    int? focusMinutes,
    int? breakMinutes,
    int? totalSessions,
    bool? physicalFocusEnabled,
    String? locationName,
    int? radiusMeters,
    bool? isCompleted,
  }) {
    return FocusPlan(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      focusMinutes: focusMinutes ?? this.focusMinutes,
      breakMinutes: breakMinutes ?? this.breakMinutes,
      totalSessions: totalSessions ?? this.totalSessions,
      physicalFocusEnabled: physicalFocusEnabled ?? this.physicalFocusEnabled,
      locationName: locationName ?? this.locationName,
      radiusMeters: radiusMeters ?? this.radiusMeters,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
