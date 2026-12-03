import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/service_provider_model.dart';

class JobDetailsProviderCard extends StatelessWidget {
  const JobDetailsProviderCard({
    super.key,
    required this.provider,
    required this.onReviewTap,
  });

  final ServiceProviderModel provider;
  final VoidCallback onReviewTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Service by',
          style: context.tt.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 15.spMin,
            color: UColors.textDark,
          ),
        ),
        12.verticalSpace,
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                provider.image,
                width: 78.w,
                height: 78.w,
                fit: BoxFit.contain,
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider.name,
                    style: context.tt.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.spMin,
                      color: UColors.textDark,
                    ),
                  ),
                  4.verticalSpace,
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        color: const Color(0xFFFFB300),
                        size: 16.spMin,
                      ),
                      3.horizontalSpace,
                      Text(
                        '${provider.rating}',
                        style: context.tt.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 12.spMin,
                          color: const Color(0xFFF59E0B),
                        ),
                      ),
                      6.horizontalSpace,
                      GestureDetector(
                        onTap: onReviewTap,
                        behavior: HitTestBehavior.opaque,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 2.h),
                          child: Text(
                            '(${provider.reviewCount} Review)',
                            style: context.tt.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                              fontSize: 13.spMin,
                              color: const Color(0xFF1D63B8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Price',
                        style: context.tt.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 13.spMin,
                          color: UColors.textDark,
                        ),
                      ),
                      Text(
                        provider.price,
                        style: context.tt.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.spMin,
                          color: const Color(0xFFF59E0B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
