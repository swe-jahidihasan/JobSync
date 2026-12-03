import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'widgets/job_details_image_gallery.dart';
import 'widgets/job_details_info_row.dart';
import 'widgets/job_details_provider_card.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key});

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
                    onPressed: controller.onJobDetailsBackTap,
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: UColors.textDark,
                      size: 20.spMin,
                    ),
                  ),
                  4.horizontalSpace,
                  Expanded(
                    child: Text(
                      controller.jobDetails.value.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.tt.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        fontSize: 16.spMin,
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
                padding: EdgeInsets.fromLTRB(16.w, 6.h, 16.w, 16.h),
                child: Obx(() {
                  final job = controller.jobDetails.value;
                  return Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(14.r),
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
                        Text(
                          job.title,
                          style: context.tt.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 15.spMin,
                            color: UColors.textDark,
                          ),
                        ),
                        12.verticalSpace,
                        JobDetailsImageGallery(
                          images: job.images,
                          selectedIndex: controller.selectedJobImageIndex.value,
                          onSelectImage: controller.onSelectJobImage,
                        ),
                        14.verticalSpace,
                        Text(
                          'Job Details',
                          style: context.tt.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 12.spMin,
                            color: UColors.textDark,
                          ),
                        ),
                        6.verticalSpace,
                        Text(
                          job.description,
                          style: context.tt.bodySmall?.copyWith(
                            fontSize: 12.spMin,
                            color: const Color(0xFF4B5563),
                            height: 1.4,
                          ),
                        ),
                        10.verticalSpace,
                        JobDetailsInfoRow(
                          label: 'Service',
                          value: job.service,
                        ),
                        JobDetailsInfoRow(
                          label: 'Specializations',
                          value: job.specializations,
                        ),
                        JobDetailsInfoRow(
                          label: 'Address',
                          value: job.address,
                        ),
                        JobDetailsInfoRow(
                          label: 'Booking date',
                          value: job.bookingDate,
                        ),
                        JobDetailsInfoRow(
                          label: 'Booking Hours',
                          value: job.bookingHours,
                        ),
                        14.verticalSpace,
                        JobDetailsProviderCard(
                          provider: controller.jobProvider.value,
                          onReviewTap: controller.onReviewTap,
                        ),
                        14.verticalSpace,
                        const Divider(
                          color: Color(0xFFE5E7EB),
                          thickness: 1,
                          height: 1,
                        ),
                        14.verticalSpace,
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
                              job.totalPrice,
                              style: context.tt.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.spMin,
                                color: UColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
              child: SizedBox(
                width: double.infinity,
                height: 46.h,
                child: OutlinedButton(
                  onPressed: controller.onCompleteJob,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: UColors.white,
                    foregroundColor: UColors.textDark,
                    side: const BorderSide(
                      color: Color(0xFF6B7280),
                      width: 1.2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    'Complete Job',
                    style: context.tt.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.spMin,
                      color: UColors.textDark,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
