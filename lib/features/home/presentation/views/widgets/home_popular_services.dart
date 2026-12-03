import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'home_section_header.dart';
import 'home_service_card.dart';

class HomePopularServices extends StatelessWidget {
  const HomePopularServices({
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
          title: 'Popular Services',
          onViewAll: controller.onViewAllServices,
        ),
        14.verticalSpace,
        Obx(
          () => Row(
            children: controller.services
                .map(
                  (service) => Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: HomeServiceCard(
                        service: service,
                        onTap: () => controller.onServiceTap(service),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
