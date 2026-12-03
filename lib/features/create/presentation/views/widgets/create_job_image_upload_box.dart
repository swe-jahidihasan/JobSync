import 'dart:ui' as ui show PathMetric;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'create_job_form_field.dart';

class CreateJobImageUploadBox extends StatelessWidget {
  const CreateJobImageUploadBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CreateFieldLabel(text: 'Upload Images (Optional)'),
        8.verticalSpace,
        CustomPaint(
          painter: _DashedRoundedRectPainter(
            color: const Color(0xFFCBD5E1),
            strokeWidth: 1.2,
            radius: 10.r,
            dashWidth: 5,
            dashSpace: 4,
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
            decoration: BoxDecoration(
              color: UColors.white,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.file_upload_outlined,
                  color: UColors.textDark,
                  size: 24.spMin,
                ),
                8.verticalSpace,
                Text(
                  'Click to upload images',
                  style: context.tt.bodySmall?.copyWith(
                    fontSize: 13.spMin,
                    fontWeight: FontWeight.w500,
                    color: UColors.textDark,
                  ),
                ),
                4.verticalSpace,
                Text(
                  'Max 5 images',
                  style: context.tt.bodySmall?.copyWith(
                    fontSize: 11.spMin,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedRoundedRectPainter extends CustomPainter {
  const _DashedRoundedRectPainter({
    required this.color,
    required this.strokeWidth,
    required this.radius,
    required this.dashWidth,
    required this.dashSpace,
  });

  final Color color;
  final double strokeWidth;
  final double radius;
  final double dashWidth;
  final double dashSpace;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final RRect rRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final Path path = Path()..addRRect(rRect);
    for (final ui.PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double next = (distance + dashWidth).clamp(0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedRectPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.radius != radius;
  }
}
