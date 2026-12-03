import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';

class VerifyIllustrationDot extends StatelessWidget {
  const VerifyIllustrationDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8.w,
      height: 8.h,
      decoration: const BoxDecoration(
        color: UColors.primary,
        shape: BoxShape.circle,
      ),
    );
  }
}

class VerifyIllustration extends StatelessWidget {
  const VerifyIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Speech Bubble
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: UColors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: UColors.grey,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: UColors.primary.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const VerifyIllustrationDot(),
                SizedBox(width: 6.w),
                const VerifyIllustrationDot(),
                SizedBox(width: 6.w),
                const VerifyIllustrationDot(),
              ],
            ),
          ),
          SizedBox(width: 14.w),
          // Stylized character
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Head
              Container(
                width: 22.w,
                height: 22.h,
                decoration: const BoxDecoration(
                  color: UColors.primary,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(height: 3.h),
              // Body with arm pointing left
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pointing Arm
                  Container(
                    width: 14.w,
                    height: 5.h,
                    margin: EdgeInsets.only(top: 4.h),
                    decoration: BoxDecoration(
                      color: UColors.primary,
                      borderRadius: BorderRadius.circular(3.r),
                    ),
                  ),
                  // Torso
                  Container(
                    width: 18.w,
                    height: 28.h,
                    decoration: BoxDecoration(
                      color: UColors.primary,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              // Legs
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: UColors.darkerGrey,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Container(
                    width: 6.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: UColors.darkerGrey,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
