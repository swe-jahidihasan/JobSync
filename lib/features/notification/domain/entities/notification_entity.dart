class NotificationEntity {
  final String id;
  final String title;
  final String message;
  final String? timestamp;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    this.timestamp,
  });
}
