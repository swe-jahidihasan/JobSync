import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/app_assets.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';

import '../../../domain/usecases/onboarding_usecase.dart';

class OnboardingController extends GetxController {
  final OnboardingUseCase useCase;

  OnboardingController(this.useCase);

  final List<String> page = [
    AppAssets.onboarding1,
    AppAssets.onboarding2,
    AppAssets.onboarding3,
  ];

  final PageController pageController = PageController();
  final RxInt _isCurrentPage = 0.obs;

  int get currentPage => _isCurrentPage.value;

  String get titleText => switch (_isCurrentPage.value) {
    1 => UTexts.onboardingTitle2,
    2 => UTexts.onboardingTitle3,
    _ => UTexts.onboardingTitle1,
  };

  String get subTitleText => switch (_isCurrentPage.value) {
    1 => UTexts.onboardingSubtitle2,
    2 => UTexts.onboardingSubtitle3,
    _ => UTexts.onboardingSubtitle1,
  };

  String get buttonText =>
      _isCurrentPage.value == 2 ? UTexts.continueText : UTexts.next;

  void onPageChanged(int index) {
    _isCurrentPage.value = index;
  }

  void nextPage() {
    if (_isCurrentPage.value == 2) {
      _isCurrentPage.value = 0;
      AppRouter.goNamed(RoutePath.userRoleScreen);
    } else {
      _isCurrentPage.value++;
      pageController.animateToPage(
        _isCurrentPage.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
