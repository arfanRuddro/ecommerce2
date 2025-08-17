class Comment {
  final String id;
  final String username;
  final String text;
  final DateTime timestamp;

  Comment({
    required this.id,
    required this.username,
    required this.text,
    required this.timestamp,
  });

  String get formattedTime {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m ago';
    if (difference.inDays < 1) return '${difference.inHours}h ago';
    return '${difference.inDays}d ago';
  }
}