import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_button.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_email_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_illustration.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_password_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_remember_forgot_row.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_sign_up_prompt.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_title.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_in_welcome_header.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignInController controller =
        Get.put(GetIt.instance<SignInController>());

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.md.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SignInWelcomeHeader(),
              USizes.md.verticalSpace,
              const SignInIllustration(),
              USizes.lg.verticalSpace,
              const SignInTitle(),
              USizes.lg.verticalSpace,
              SignInEmailField(controller: controller),
              USizes.spaceBtwInputFields.verticalSpace,
              SignInPasswordField(controller: controller),
              USizes.sm.verticalSpace,
              SignInRememberForgotRow(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              SignInButton(controller: controller),
              USizes.md.verticalSpace,
              SignInSignUpPrompt(controller: controller),
              USizes.md.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
