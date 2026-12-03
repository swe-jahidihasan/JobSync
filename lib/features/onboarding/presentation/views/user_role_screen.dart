import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/common/custom_outline_button.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/core/routes/app_router.dart';
import 'package:job_sync/core/routes/route_path.dart';

class UserRoleScreen extends StatelessWidget {
  const UserRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: USizes.md,
          vertical: USizes.md,
        ),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: Text(
                  "Welcome to Handyman",
                  style: context.tt.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: SizedBox(
                height: 230.h,
                width: 320.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                    "assets/images/handyman.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            60.verticalSpace,

            Expanded(
              flex: 1,
              child: Column(
                children: [
                  Text(
                    "Join As",
                    style: context.tt.titleLarge?.copyWith(color: UColors.primary)
                  ),
                  USizes.md.verticalSpace,
                  CustomElevatedButton(
                    onPressed: () {
                      AppRouter.pushNamed(RoutePath.signInScreen);
                    },
                    buttonText: "Client",
                  ),
                  USizes.md.verticalSpace,
                  CustomOutlineButton(
                    onPressed: () {
                      AppRouter.pushNamed(RoutePath.signInScreen);
                    },
                    buttonText: "Provider",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
