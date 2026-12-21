class SessionHistory {
  final String id;
  final String planTitle;
  final String category;
  final int durationMinutes;
  final int sessionsCompleted;
  final DateTime completedAt;
  final String status; // 'Selesai' | 'Dihentikan'
  final bool physicalFocusVerified;

  const SessionHistory({
    required this.id,
    required this.planTitle,
    required this.category,
    required this.durationMinutes,
    required this.sessionsCompleted,
    required this.completedAt,
    this.status = 'Selesai',
    this.physicalFocusVerified = true,
  });
}
