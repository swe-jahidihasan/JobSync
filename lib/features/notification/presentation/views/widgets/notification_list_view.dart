import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/features/notification/presentation/manager/controller/notification_controller.dart';
import 'notification_item_card.dart';

class NotificationListView extends StatelessWidget {
  const NotificationListView({
    super.key,
    required this.controller,
  });

  final NotificationController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        itemCount: controller.notifications.length,
        separatorBuilder: (_, __) => 12.verticalSpace,
        itemBuilder: (context, index) {
          final item = controller.notifications[index];
          return NotificationItemCard(
            notification: item,
            onTap: () => controller.onNotificationTap(item),
          );
        },
      ),
    );
  }
}
