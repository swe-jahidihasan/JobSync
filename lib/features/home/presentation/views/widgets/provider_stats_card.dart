import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/provider_stats_model.dart';

class ProviderStatsCard extends StatelessWidget {
  const ProviderStatsCard({
    super.key,
    required this.stats,
  });

  final ProviderStatsModel stats;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.star_rounded,
                color: const Color(0xFFFFB300),
                size: 24.spMin,
              ),
              4.verticalSpace,
              Text(
                '${stats.rating}',
                style: context.tt.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.spMin,
                  color: UColors.textDark,
                ),
              ),
              2.verticalSpace,
              Text(
                'Rating',
                style: context.tt.bodySmall?.copyWith(
                  color: UColors.darkGrey,
                  fontSize: 11.spMin,
                ),
              ),
            ],
          ),
          Container(
            height: 40.h,
            width: 1,
            color: const Color(0xFFEEF2F6),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: const Color(0xFF4CAF50),
                size: 24.spMin,
              ),
              4.verticalSpace,
              Text(
                '${stats.completedOrders} Orders',
                style: context.tt.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.spMin,
                  color: UColors.textDark,
                ),
              ),
              2.verticalSpace,
              Text(
                'completed',
                style: context.tt.bodySmall?.copyWith(
                  color: UColors.darkGrey,
                  fontSize: 11.spMin,
                ),
              ),
            ],
          ),
          Container(
            height: 40.h,
            width: 1,
            color: const Color(0xFFEEF2F6),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.workspace_premium_outlined,
                color: const Color(0xFFAB47BC),
                size: 24.spMin,
              ),
              4.verticalSpace,
              Text(
                stats.experience,
                style: context.tt.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.spMin,
                  color: UColors.textDark,
                ),
              ),
              2.verticalSpace,
              Text(
                'Experience',
                style: context.tt.bodySmall?.copyWith(
                  color: UColors.darkGrey,
                  fontSize: 11.spMin,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
