import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({
    super.key,
    required this.title,
    required this.onViewAll,
  });

  final String title;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: context.tt.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 16.spMin,
            color: UColors.textDark,
          ),
        ),
        GestureDetector(
          onTap: onViewAll,
          behavior: HitTestBehavior.opaque,
          child: Text(
            'View all',
            style: context.tt.bodySmall?.copyWith(
              color: const Color(0xFF3B6FE8),
              fontWeight: FontWeight.w600,
              fontSize: 13.spMin,
            ),
          ),
        ),
      ],
    );
  }
}
