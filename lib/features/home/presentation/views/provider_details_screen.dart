import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'widgets/provider_bio_section.dart';
import 'widgets/provider_booking_rate_row.dart';
import 'widgets/provider_details_banner.dart';
import 'widgets/provider_gallery_section.dart';
import 'widgets/provider_header_info.dart';
import 'widgets/provider_reviews_section.dart';
import 'widgets/provider_skills_section.dart';
import 'widgets/provider_stats_card.dart';

class ProviderDetailsScreen extends StatelessWidget {
  const ProviderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller =
        Get.put(GetIt.instance<HomeController>());

    return Scaffold(
      backgroundColor: UColors.white,
      body: Obx(() {
        final details = controller.providerDetails.value;
        final provider = details.provider;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProviderDetailsBanner(
                image: provider.image,
                onBackTap: controller.onProviderDetailsBackTap,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProviderHeaderInfo(
                      name: provider.name,
                      profession: provider.profession,
                      onChatTap: controller.onChatWithProvider,
                    ),
                    14.verticalSpace,
                    ProviderBookingRateRow(
                      hourlyRate: details.hourlyRate,
                    ),
                    14.verticalSpace,
                    ProviderStatsCard(
                      stats: controller.providerStats.value,
                    ),
                    16.verticalSpace,
                    ProviderSkillsSection(
                      skillsSection: controller.providerSkills.value,
                    ),
                    18.verticalSpace,
                    CustomElevatedButton(
                      onPressed: controller.onAcceptProvider,
                      buttonText: 'Book',
                    ),
                    18.verticalSpace,
                    ProviderBioSection(
                      bioSection: controller.providerBio.value,
                    ),
                    18.verticalSpace,
                    ProviderGallerySection(
                      gallerySection: controller.providerGallery.value,
                      onViewAll: controller.onViewAllGallery,
                    ),
                    18.verticalSpace,
                    ProviderReviewsSection(
                      reviews: controller.providerReviews,
                    ),
                    16.verticalSpace,
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
