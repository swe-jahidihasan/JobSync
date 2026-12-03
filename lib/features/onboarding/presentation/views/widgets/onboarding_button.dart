import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/onboarding/presentation/manager/controller/onboarding_controller.dart';

class OnboardingButton extends StatelessWidget {
  const OnboardingButton({
    super.key,
    required this.controller,
  });

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: USizes.lg.w),
      child: Obx(
        () => CustomElevatedButton(
          onPressed: controller.nextPage,
          buttonText: controller.buttonText,
        ),
      ),
    );
  }
}

