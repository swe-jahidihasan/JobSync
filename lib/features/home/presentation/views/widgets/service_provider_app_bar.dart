import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class ServiceProviderAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ServiceProviderAppBar({
    super.key,
    required this.onBackTap,
  });

  final VoidCallback onBackTap;

  @override
  Size get preferredSize => Size.fromHeight(USizes.appBarHeight.h);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        height: USizes.appBarHeight.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          children: [
            GestureDetector(
              onTap: onBackTap,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.all(4.r),
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: UColors.black,
                  size: 18.spMin,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'Service Provider',
                  style: context.tt.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.spMin,
                    color: UColors.textDark,
                  ),
                ),
              ),
            ),
            SizedBox(width: 26.w),
          ],
        ),
      ),
    );
  }
}
