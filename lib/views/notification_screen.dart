import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/notification_controller.dart';
import '../../utils/app_colors.dart';
import '../../utils/text_styles.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification'),
        actions: [
          TextButton(
            onPressed: controller.markAllAsRead,
            child: Text(
              'Mark all as read',
              style: TextStyles.bodyText.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
      body: Obx(() => ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: controller.notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final notification = controller.notifications[index];
          return ListTile(
            leading: _buildNotificationIcon(notification.type),
            title: Text(notification.type, style: TextStyles.subheading),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification.message),
                const SizedBox(height: 4),
                Text(
                  notification.time,
                  style: TextStyles.caption,
                ),
              ],
            ),
            tileColor: notification.isRead ? null : Colors.grey.withOpacity(0.1),
          );
        },
      )),
    );
  }

  Widget _buildNotificationIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'Alert':
        icon = Icons.notifications_active;
        color = Colors.red;
        break;
      case 'Flash sale':
        icon = Icons.local_offer;
        color = Colors.orange;
        break;
      default:
        icon = Icons.info;
        color = Colors.blue;
    }

    return Icon(icon, color: color);
  }
}