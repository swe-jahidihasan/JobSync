import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class JobDetailsInfoRow extends StatelessWidget {
  const JobDetailsInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.tt.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 12.spMin,
              color: UColors.textDark,
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: context.tt.bodySmall?.copyWith(
                fontSize: 12.spMin,
                color: const Color(0xFF4B5563),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
