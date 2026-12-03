import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/notification/data/models/notification_model.dart';

class NotificationItemCard extends StatelessWidget {
  const NotificationItemCard({
    super.key,
    required this.notification,
    this.onTap,
  });

  final NotificationModel notification;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: UColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: const Color(0xFFF0F3F6),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification.title,
              style: context.tt.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 14.spMin,
                color: const Color(0xFF1E3A8A),
              ),
            ),
            6.verticalSpace,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    notification.message,
                    style: context.tt.bodySmall?.copyWith(
                      fontSize: 12.spMin,
                      color: UColors.darkGrey,
                      height: 1.35,
                    ),
                  ),
                ),
                if (notification.timestamp != null &&
                    notification.timestamp!.isNotEmpty) ...[
                  12.horizontalSpace,
                  Text(
                    notification.timestamp!,
                    style: context.tt.bodySmall?.copyWith(
                      fontSize: 11.spMin,
                      color: const Color(0xFF9E9E9E),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
