import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/app_assets.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/bottom_nav/presentation/manager/controller/bottom_nav_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'custom_bottom_nav_item.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({
    super.key,
    required this.controller,
  });

  final BottomNavController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6FC),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.r),
        ),
        boxShadow: [
          BoxShadow(
            color: UColors.primary.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Obx(
            () {
              final int currentIndex = controller.selectedIndex.value;

              return Row(
                children: [
                  CustomBottomNavItem(
                    icon: currentIndex == 0
                        ? AppAssets.iconHome
                        : AppAssets.iconPost,
                    label: UTexts.home,
                    isSelected: currentIndex == 0,
                    onTap: () => controller.changeIndex(0),
                  ),
                  CustomBottomNavItem(
                    icon: AppAssets.iconPost,
                    label: UTexts.post,
                    isSelected: currentIndex == 1,
                    onTap: () => controller.changeIndex(1),
                  ),
                  CustomBottomNavItem(
                    icon: AppAssets.iconJob,
                    label: UTexts.job,
                    isSelected: currentIndex == 2,
                    onTap: () => controller.changeIndex(2),
                  ),
                  CustomBottomNavItem(
                    icon: AppAssets.iconMessage,
                    label: UTexts.chat,
                    isSelected: currentIndex == 3,
                    onTap: () => controller.changeIndex(3),
                  ),
                  CustomBottomNavItem(
                    icon: AppAssets.iconWallet,
                    label: UTexts.wallet,
                    isSelected: currentIndex == 4,
                    onTap: () => controller.changeIndex(4),
                  ),
                  CustomBottomNavItem(
                    icon: AppAssets.iconProfile,
                    label: UTexts.profile,
                    isSelected: currentIndex == 5,
                    onTap: () => controller.changeIndex(5),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
