import 'package:get/get.dart';
import '../models/notification_model.dart';

class NotificationController extends GetxController {
  final notifications = <Notification>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadNotifications();
  }

  void loadNotifications() {
    notifications.assignAll(dummyNotifications);
  }

  void markAllAsRead() {
    for (var notification in notifications) {
      notification.isRead = true;
    }
    notifications.refresh();
  }
}

final dummyNotifications = [
  Notification(
    type: 'Alert',
    message: 'Your order has been viewed! Track your package progress on activity.',
    time: '2 Minutes ago',
    isRead: false,
  ),
  Notification(
    type: 'Info',
    message: 'Check out our latest arrivals for the season. Don\'t miss out on the hottest trends!',
    time: '3 Hours ago',
    isRead: false,
  ),
  // Add other notifications...
];