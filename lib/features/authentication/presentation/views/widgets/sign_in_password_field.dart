import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';

class SignInPasswordField extends StatelessWidget {
  const SignInPasswordField({
    super.key,
    required this.controller,
  });

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CustomTextField(
        label: UTexts.password,
        hintText: 'Enter your password',
        controller: controller.passwordController,
        obscureText: controller.isPasswordHidden.value,
        textInputAction: TextInputAction.done,
        suffixIcon: IconButton(
          onPressed: controller.togglePasswordVisibility,
          icon: Icon(
            controller.isPasswordHidden.value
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
