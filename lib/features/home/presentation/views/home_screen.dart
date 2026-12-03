import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'widgets/home_header.dart';
import 'widgets/home_popular_providers.dart';
import 'widgets/home_popular_services.dart';
import 'widgets/home_search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller =
        Get.put(GetIt.instance<HomeController>());

    return Scaffold(
      backgroundColor: UColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.sm.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(controller: controller),
              USizes.spaceBtwItems.verticalSpace,
              HomeSearchBar(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              HomePopularServices(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              HomePopularProviders(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
