import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'home_provider_card.dart';
import 'home_section_header.dart';

class HomePopularProviders extends StatelessWidget {
  const HomePopularProviders({
    super.key,
    required this.controller,
  });

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HomeSectionHeader(
          title: 'Popular Service Providers',
          onViewAll: controller.onViewAllProviders,
        ),
        14.verticalSpace,
        Obx(
          () => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.providers.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 14.h,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final provider = controller.providers[index];
              return HomeProviderCard(
                provider: provider,
                onDetailsTap: () => controller.onProviderDetails(provider),
              );
            },
          ),
        ),
      ],
    );
  }
}
