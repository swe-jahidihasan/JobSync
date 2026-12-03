import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/reset_password_controller.dart';

class ResetPasswordConfirmPasswordField extends StatelessWidget {
  const ResetPasswordConfirmPasswordField({
    super.key,
    required this.controller,
  });

  final ResetPasswordController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CustomTextField(
        label: UTexts.confirmNewPassword,
        hintText: UTexts.enterYourPassword,
        controller: controller.confirmPasswordController,
        obscureText: controller.isConfirmPasswordHidden.value,
        textInputAction: TextInputAction.done,
        suffixIcon: IconButton(
          onPressed: controller.toggleConfirmPasswordVisibility,
          icon: Icon(
            controller.isConfirmPasswordHidden.value
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: UColors.primary,
            size: USizes.iconMd.spMin,
          ),
        ),
      ),
    );
  }
}
