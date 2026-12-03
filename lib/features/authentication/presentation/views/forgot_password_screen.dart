import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/common/custom_app_bar.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/forgot_password_controller.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/forgot_password_button.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/forgot_password_email_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/forgot_password_subtitle.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordController controller =
        Get.put(GetIt.instance<ForgotPasswordController>());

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
              CustomAppBar(title: UTexts.forgetPassword),
              USizes.spaceBtwSections.verticalSpace,
              const ForgotPasswordSubtitle(),
              USizes.spaceBtwSections.verticalSpace,
              ForgotPasswordEmailField(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              USizes.md.verticalSpace,
              ForgotPasswordButton(controller: controller),
              USizes.lg.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
