import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/onboarding/presentation/manager/controller/onboarding_controller.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    super.key,
    required this.controller,
  });

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      itemCount: controller.page.length,
      onPageChanged: controller.onPageChanged,
      itemBuilder: (context, index) {
        return Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: USizes.md.w),
            child: Image.asset(
              controller.page[index],
              fit: BoxFit.contain,
            ),
          ),
        );
      },
    );
  }
}
