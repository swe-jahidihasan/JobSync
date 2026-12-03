import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'widgets/review_summary_card.dart';

class ReviewSummaryScreen extends StatelessWidget {
  const ReviewSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(GetIt.instance<HomeController>());

    return Scaffold(
      backgroundColor: UColors.light,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(USizes.appBarHeight.h),
        child: SafeArea(
          bottom: false,
          child: Container(
            height: USizes.appBarHeight.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Obx(
              () => Row(
                children: [
                  IconButton(
                    onPressed: controller.onReviewSummaryBackTap,
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: UColors.textDark,
                      size: 20.spMin,
                    ),
                  ),
                  4.horizontalSpace,
                  Expanded(
                    child: Text(
                      controller.reviewSummary.value.screenTitle,
                      style: context.tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 17.spMin,
                        color: UColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 20.h),
                child: Obx(() {
                  final summary = controller.reviewSummary.value;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        summary.sectionTitle,
                        style: context.tt.titleMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.spMin,
                          color: const Color(0xFF4B5563),
                        ),
                      ),
                      12.verticalSpace,
                      ReviewSummaryCard(summary: summary),
                    ],
                  );
                }),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 20.h),
              child: CustomElevatedButton(
                onPressed: controller.onBookReviewSummary,
                buttonText: 'Book',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
