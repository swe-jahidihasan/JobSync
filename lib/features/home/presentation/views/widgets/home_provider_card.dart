import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/service_provider_model.dart';

class HomeProviderCard extends StatelessWidget {
  const HomeProviderCard({
    super.key,
    required this.provider,
    this.onDetailsTap,
  });

  final ServiceProviderModel provider;
  final VoidCallback? onDetailsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.r),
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
          Expanded(
            child: Center(
              child: Image.asset(
                provider.image,
                fit: BoxFit.contain,
              ),
            ),
          ),
          8.verticalSpace,
          Text(
            provider.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.tt.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 14.spMin,
              color: UColors.textDark,
            ),
          ),
          2.verticalSpace,
          Text(
            provider.profession,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.tt.bodySmall?.copyWith(
              color: UColors.darkGrey,
              fontSize: 12.spMin,
            ),
          ),
          6.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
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
                      color: UColors.textDark,
                    ),
                  ),
                ],
              ),
              Text(
                provider.price,
                style: context.tt.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0E2372),
                  fontSize: 14.spMin,
                ),
              ),
            ],
          ),
          8.verticalSpace,
          SizedBox(
            width: double.infinity,
            height: 32.h,
            child: ElevatedButton(
              onPressed: onDetailsTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0E2372),
                foregroundColor: UColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6.r),
                ),
                padding: EdgeInsets.zero,
                elevation: 0,
              ),
              child: Text(
                'Details',
                style: context.tt.labelMedium?.copyWith(
                  color: UColors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.spMin,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
