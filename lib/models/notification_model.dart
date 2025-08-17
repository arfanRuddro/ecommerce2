class Notification {
  final String type;
  final String message;
  final String time;
  bool isRead;

  Notification({
    required this.type,
    required this.message,
    required this.time,
    this.isRead = false,
  });
}