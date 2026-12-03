import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/onboarding/presentation/manager/controller/onboarding_controller.dart';
import 'package:job_sync/features/onboarding/presentation/views/widgets/onboarding_button.dart';
import 'package:job_sync/features/onboarding/presentation/views/widgets/onboarding_page_indicator.dart';
import 'package:job_sync/features/onboarding/presentation/views/widgets/onboarding_page_view.dart';
import 'package:job_sync/features/onboarding/presentation/views/widgets/onboarding_subtitle.dart';
import 'package:job_sync/features/onboarding/presentation/views/widgets/onboarding_title.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller =
        Get.put(GetIt.instance<OnboardingController>());

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            USizes.md.verticalSpace,
            Expanded(
              flex: 5,
              child: OnboardingPageView(controller: controller),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OnboardingTitle(controller: controller),
                  USizes.sm.verticalSpace,
                  OnboardingSubtitle(controller: controller),
                  USizes.spaceBtwSections.verticalSpace,
                  OnboardingPageIndicator(controller: controller),
                ],
              ),
            ),
            OnboardingButton(controller: controller),
            USizes.lg.verticalSpace,
          ],
        ),
      ),
    );
  }
}
