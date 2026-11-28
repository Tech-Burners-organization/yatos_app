enum NotificationType { tripCode, tripCompleted, upcomingTrip, bookingRequest, reviewReceived, general }

class NotificationItem {
  final String title;
  final String description;
  final String timeAgo;
  final String dateGroup; // 'Today', 'Yesterday', বা exact date
  final NotificationType type;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.dateGroup,
    required this.type,
    this.isRead = false,
  });
}