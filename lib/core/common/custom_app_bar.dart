import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.onBackTap,
  });

  final String title;
  final VoidCallback? onBackTap;

  @override
  Size get preferredSize => Size.fromHeight(USizes.appBarHeight.h);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: USizes.appBarHeight.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: onBackTap ??
                  () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      Navigator.maybePop(context);
                    }
                  },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: UColors.primary,
                size: USizes.iconSm.spMin,
              ),
            ),
            Text(
              title,
              style: context.tt.headlineSmall?.copyWith(
                color: UColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(width: USizes.iconMd.w),
          ],
        ),
      ),
    );
  }
}

