
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/features/notification/presentation/manager/controller/notification_controller.dart';
import 'widgets/notification_app_bar.dart';
import 'widgets/notification_list_view.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NotificationController controller =
        Get.put(GetIt.instance<NotificationController>());

    return Scaffold(
      backgroundColor: UColors.white,
      appBar: NotificationAppBar(
        onBackTap: controller.onBackTap,
      ),
      body: SafeArea(
        child: NotificationListView(
          controller: controller,
        ),
      ),
    );
  }
}
