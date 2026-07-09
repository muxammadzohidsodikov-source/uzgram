class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.type,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String type;
  final bool isRead;
}

