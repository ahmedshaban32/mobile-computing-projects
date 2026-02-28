class Goal {
  final String id;
  final String title;
  final String subtitle;
  bool isCompleted;
  final DateTime createdAt;

  Goal({
    required this.id,
    required this.title,
    this.subtitle = '',
    this.isCompleted = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  String get timeLabel {
    if (isCompleted) {
      final h = createdAt.hour;
      final m = createdAt.minute.toString().padLeft(2, '0');
      final period = h >= 12 ? 'PM' : 'AM';
      final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
      return 'Completed at $hour:$m $period';
    }
    return 'Due today • ${_formatTime(createdAt)}';
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour;
    final m = dt.minute.toString().padLeft(2, '0');
    final period = h >= 12 ? 'PM' : 'AM';
    final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hour:$m $period';
  }
}
