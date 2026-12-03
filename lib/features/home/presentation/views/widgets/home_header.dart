import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/home_header_model.dart';
import 'package:job_sync/features/home/presentation/manager/controller/home_controller.dart';

class HomeLogo extends StatelessWidget {
  const HomeLogo({
    super.key,
    required this.logoAsset,
    required this.brandAsset,
  });

  final String logoAsset;
  final String brandAsset;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          logoAsset,
          height: 30.h,
          width: 30,
          fit: BoxFit.contain,
        ),
        Image.asset(
          brandAsset,
          height: 38.h,
          width: 60,
          fit: BoxFit.contain,
        ),
      ],
    );
  }
}

class HomeGreeting extends StatelessWidget {
  const HomeGreeting({
    super.key,
    required this.header,
  });

  final HomeHeaderModel header;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: TextSpan(
            text: header.greetingPrefix,
            style: context.tt.titleMedium?.copyWith(
              color: const Color(0xFF386BF6),
              fontWeight: FontWeight.bold,
              fontSize: 16.spMin,
            ),
            children: [
              TextSpan(
                text: header.userName,
                style: context.tt.titleMedium?.copyWith(
                  color: UColors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.spMin,
                ),
              ),
            ],
          ),
        ),
        2.verticalSpace,
        Text(
          header.subtitle,
          style: context.tt.bodySmall?.copyWith(
            color: UColors.darkGrey,
            fontSize: 12.spMin,
          ),
        ),
      ],
    );
  }
}

class HomeNotificationButton extends StatelessWidget {
  const HomeNotificationButton({
    super.key,
    required this.iconAsset,
    required this.onTap,
  });

  final String iconAsset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 42.r,
        height: 42.r,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFFF4F7FE),
          border: Border.all(
            color: const Color(0xFFD6E2FB),
            width: 1,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            iconAsset,
            width: 20.w,
            height: 20.h,
          ),
        ),
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.controller,
  });

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final header = controller.headerSection.value;
      return Row(
        children: [
          HomeLogo(
            logoAsset: header.logoAsset,
            brandAsset: header.brandAsset,
          ),
          10.horizontalSpace,
          Expanded(
            child: HomeGreeting(header: header),
          ),
          HomeNotificationButton(
            iconAsset: header.notificationIconAsset,
            onTap: controller.onNotificationTap,
          ),
        ],
      );
    });
  }
}
