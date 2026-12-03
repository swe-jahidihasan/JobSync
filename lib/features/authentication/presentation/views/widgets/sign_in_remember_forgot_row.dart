import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';

class SignInRememberForgotRow extends StatelessWidget {
  const SignInRememberForgotRow({
    super.key,
    required this.controller,
  });

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () =>
              controller.toggleRememberMe(!controller.isRememberMe.value),
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: USizes.iconMd.h,
                width: USizes.iconMd.w,
                child: Obx(
                  () => Checkbox(
                    value: controller.isRememberMe.value,
                    onChanged: controller.toggleRememberMe,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    side: const BorderSide(color: UColors.primary, width: 1.5),
                  ),
                ),
              ),
              USizes.sm.horizontalSpace,
              Text(
                'Remember Me',
                style: context.tt.bodyLarge,
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: controller.onForgotPassword,
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'Forgot password?',
            style: context.tt.bodyMedium?.copyWith(
              color: UColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
