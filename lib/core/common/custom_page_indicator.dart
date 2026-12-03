import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';

class CustomPageIndicator extends StatelessWidget {
  const CustomPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor = UColors.primary,
    this.inactiveColor = UColors.grey,
    this.dotHeight,
    this.activeDotWidth,
    this.inactiveDotWidth,
  });

  final int count;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;
  final double? dotHeight;
  final double? activeDotWidth;
  final double? inactiveDotWidth;

  @override
  Widget build(BuildContext context) {
    final double height = dotHeight ?? 6.h;
    final double activeWidth = activeDotWidth ?? 24.w;
    final double inactiveWidth = inactiveDotWidth ?? 6.w;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) {
          final bool isActive = currentIndex == index;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: EdgeInsets.symmetric(horizontal: 4.w),
            height: height,
            width: isActive ? activeWidth : inactiveWidth,
            decoration: BoxDecoration(
              color: isActive ? activeColor : inactiveColor,
              borderRadius: BorderRadius.circular(4.r),
            ),
          );
        },
      ),
    );
  }
}

