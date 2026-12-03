import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/onboarding/presentation/manager/controller/onboarding_controller.dart';

class OnboardingSubtitle extends StatelessWidget {
  const OnboardingSubtitle({
    super.key,
    required this.controller,
  });

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: USizes.xl.w),
        child: Obx(
          () => Text(
            controller.subTitleText,
            style: context.tt.bodyMedium?.copyWith(
              color: UColors.darkGrey,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
