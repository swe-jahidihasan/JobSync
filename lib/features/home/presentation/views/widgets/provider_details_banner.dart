import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';

class ProviderDetailsBanner extends StatelessWidget {
  const ProviderDetailsBanner({
    super.key,
    required this.image,
    required this.onBackTap,
  });

  final String image;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250.h,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF4A80F6),
            Color(0xFF90B8FF),
            Color(0xFFFFFFFF),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16.h,
            left: 16.w,
            child: SafeArea(
              child: GestureDetector(
                onTap: onBackTap,
                behavior: HitTestBehavior.opaque,
                child: CircleAvatar(
                  radius: 18.r,
                  backgroundColor: UColors.white,
                  child: Icon(
                    Icons.arrow_back_rounded,
                    color: UColors.black,
                    size: 20.spMin,
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              image,
              height: 230.h,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
