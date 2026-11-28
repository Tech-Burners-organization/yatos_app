import 'package:get/get.dart';
import 'package:yatos/features/notifications/model/notification_item.dart';
import 'package:yatos/services/app_theme_service.dart';

class NotificationController extends GetxController {
  final notifications = <NotificationItem>[].obs;

  bool get isOwner => Get.find<AppThemeService>().isOwner;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    if (isOwner) {
      notifications.value = _ownerMockData();
    } else {
      notifications.value = _userMockData();
    }
  }

  // ── User role notifications ──
  List<NotificationItem> _userMockData() => [
    NotificationItem(
      title: 'Trip Completed – Leave a review',
      description: 'Your trip code is ****. Share it with your boat owner and enjoy your ride!',
      timeAgo: '4 hour ago',
      dateGroup: 'Today',
      type: NotificationType.tripCompleted,
    ),
    NotificationItem(
      title: 'Upcoming Trip Reminder',
      description: 'Don\'t forget your cruise with "Sea Breeze" tomorrow at 9:30 AM.',
      timeAgo: '2 min ago',
      dateGroup: 'Today',
      type: NotificationType.upcomingTrip,
    ),
    NotificationItem(
      title: 'Your Trip Code',
      description: 'Your trip code is ****. Share it with your boat owner and enjoy your ride!',
      timeAgo: '2 min ago',
      dateGroup: 'Today',
      type: NotificationType.tripCode,
    ),
    NotificationItem(
      title: 'Your Trip Code',
      description: 'Your trip code is ****. Share it with your boat owner and enjoy your ride!',
      timeAgo: '2 min ago',
      dateGroup: 'Yesterday',
      type: NotificationType.tripCode,
    ),
    NotificationItem(
      title: 'Your Trip Code',
      description: 'Your trip code is ****. Share it with your boat owner and enjoy your ride!',
      timeAgo: '2 min ago',
      dateGroup: 'Yesterday',
      type: NotificationType.tripCode,
    ),
    NotificationItem(
      title: 'Your Trip Code',
      description: 'Your trip code is ****. Share it with your boat owner and enjoy your ride!',
      timeAgo: '2 min ago',
      dateGroup: 'Yesterday',
      type: NotificationType.tripCode,
    ),
  ];

  // ── Owner role notifications ──
  List<NotificationItem> _ownerMockData() => [
    NotificationItem(
      title: 'New Booking Request',
      description: 'You have a new booking request for "Sunseeker Predator 74". Review and respond.',
      timeAgo: '10 min ago',
      dateGroup: 'Today',
      type: NotificationType.bookingRequest,
    ),
    NotificationItem(
      title: 'New Review Received',
      description: 'Diana Prince left a 5-star review on your listing.',
      timeAgo: '1 hour ago',
      dateGroup: 'Today',
      type: NotificationType.reviewReceived,
    ),
    NotificationItem(
      title: 'Trip Completed',
      description: 'Your trip with Carlos Martin has been marked as completed.',
      timeAgo: '3 hour ago',
      dateGroup: 'Yesterday',
      type: NotificationType.tripCompleted,
    ),
  ];

  List<String> get dateGroups {
    final seen = <String>{};
    final ordered = <String>[];
    for (final n in notifications) {
      if (seen.add(n.dateGroup)) ordered.add(n.dateGroup);
    }
    return ordered;
  }

  List<NotificationItem> byGroup(String group) =>
      notifications.where((n) => n.dateGroup == group).toList();

  void markAllRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifications.refresh();
  }

  void markRead(NotificationItem item) {
    item.isRead = true;
    notifications.refresh();
  }
}