class TrackingEvent {
  final String status;
  final String time;
  final bool isCurrent;

  TrackingEvent({
    required this.status,
    required this.time,
    this.isCurrent = false,
  });
}