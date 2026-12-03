import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/common/custom_page_indicator.dart';
import 'package:job_sync/features/onboarding/presentation/manager/controller/onboarding_controller.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.controller,
  });

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Obx(
        () => CustomPageIndicator(
          count: controller.page.length,
          currentIndex: controller.currentPage,
        ),
      ),
    );
  }
}
