import 'package:get/get.dart';
import 'package:job_sync/core/routes/app_router.dart';
import '../../../data/models/notification_model.dart';
import '../../../domain/usecases/notification_usecase.dart';

class NotificationController extends GetxController {
  final NotificationUseCase useCase;

  NotificationController(this.useCase);

  final RxList<NotificationModel> notifications = const [
    NotificationModel(
      id: '1',
      title: 'Service Accepted / Matched',
      message: 'Your service request has been\nmatched with a service provider',
      timestamp: '18 June Fri, 12 am',
    ),
    NotificationModel(
      id: '2',
      title: 'Service Completed',
      message: 'Your service was successfully\ncompleted',
      timestamp: '18 June Fri, 12 am',
    ),
    NotificationModel(
      id: '3',
      title: 'Review Reminder',
      message: 'Please leave a review for your service at 04:00 PM',
    ),
    NotificationModel(
      id: '4',
      title: 'New Chat Message',
      message: 'You received a new chat message at 08:15 PM.',
    ),
    NotificationModel(
      id: '5',
      title: 'Service In Progress',
      message: 'Your service started at 01:15 PM.',
    ),
  ].obs;

  void onBackTap() {
    AppRouter.pop();
  }

  void onNotificationTap(NotificationModel notification) {
    // Handle notification tap
  }
}
