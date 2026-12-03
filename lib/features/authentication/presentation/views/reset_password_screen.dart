import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/common/custom_app_bar.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/reset_password_controller.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/reset_password_button.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/reset_password_confirm_password_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/reset_password_new_password_field.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ResetPasswordController controller =
        Get.put(GetIt.instance<ResetPasswordController>());

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.sm.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomAppBar(title: UTexts.resetPassword),
              USizes.spaceBtwSections.verticalSpace,
              ResetPasswordNewPasswordField(controller: controller),
              USizes.spaceBtwInputFields.verticalSpace,
              ResetPasswordConfirmPasswordField(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              USizes.md.verticalSpace,
              ResetPasswordButton(controller: controller),
              USizes.lg.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
