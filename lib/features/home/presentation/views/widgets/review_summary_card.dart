import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/review_summary_model.dart';
import 'job_details_info_row.dart';

class ReviewSummaryCard extends StatelessWidget {
  const ReviewSummaryCard({
    super.key,
    required this.summary,
  });

  final ReviewSummaryModel summary;

  @override
  Widget build(BuildContext context) {
    final provider = summary.provider;
    final job = summary.jobDetails;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: UColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFFEEF2F6),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 14.w),
                child: Text(
                  provider.name,
                  style: context.tt.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.spMin,
                    color: UColors.textDark,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 14.w),
                child: Image.asset(
                  provider.image,
                  width: 72.w,
                  height: 76.h,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
          12.verticalSpace,
          const Divider(
            color: Color(0xFFE5E7EB),
            thickness: 1,
            height: 1,
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Icon(
                Icons.star_rounded,
                color: const Color(0xFFFFB300),
                size: 16.spMin,
              ),
              4.horizontalSpace,
              Text(
                '${provider.rating}',
                style: context.tt.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.spMin,
                  color: const Color(0xFFF59E0B),
                ),
              ),
              6.horizontalSpace,
              Text(
                '(${provider.reviewCount} Review)',
                style: context.tt.bodySmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 12.spMin,
                  color: const Color(0xFF1D63B8),
                ),
              ),
            ],
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Service Type',
                style: context.tt.bodySmall?.copyWith(
                  fontSize: 12.spMin,
                  color: const Color(0xFF6B7280),
                ),
              ),
              Text(
                provider.profession,
                style: context.tt.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.spMin,
                  color: UColors.textDark,
                ),
              ),
            ],
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Price',
                style: context.tt.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 12.spMin,
                  color: UColors.textDark,
                ),
              ),
              Text(
                summary.hourlyRate,
                style: context.tt.bodySmall?.copyWith(
                  fontSize: 12.spMin,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
          16.verticalSpace,
          const Divider(
            color: Color(0xFFE5E7EB),
            thickness: 1,
            height: 1,
          ),
          16.verticalSpace,
          Text(
            'Job Details',
            style: context.tt.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 13.spMin,
              color: UColors.textDark,
            ),
          ),
          10.verticalSpace,
          Text(
            job.description,
            style: context.tt.bodySmall?.copyWith(
              fontSize: 12.spMin,
              color: const Color(0xFF6B7280),
              height: 1.4,
            ),
          ),
          14.verticalSpace,
          JobDetailsInfoRow(
            label: 'Address',
            value: job.address,
          ),
          6.verticalSpace,
          JobDetailsInfoRow(
            label: 'Booking date',
            value: job.bookingDate,
          ),
          6.verticalSpace,
          JobDetailsInfoRow(
            label: 'Booking Hours',
            value: job.bookingHours,
          ),
        ],
      ),
    );
  }
}
