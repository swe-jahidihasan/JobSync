import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_button.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_confirm_password_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_email_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_header.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_name_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_password_field.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_sign_in_prompt.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/sign_up_terms_checkbox.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpController controller =
        Get.put(GetIt.instance<SignUpController>());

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
              USizes.md.verticalSpace,
              const SignUpHeader(),
              USizes.spaceBtwSections.verticalSpace,
              SignUpNameField(controller: controller),
              USizes.spaceBtwInputFields.verticalSpace,
              SignUpEmailField(controller: controller),
              USizes.spaceBtwInputFields.verticalSpace,
              SignUpPasswordField(controller: controller),
              USizes.spaceBtwInputFields.verticalSpace,
              SignUpConfirmPasswordField(controller: controller),
              USizes.md.verticalSpace,
              SignUpTermsCheckbox(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              SignUpButton(controller: controller),
              USizes.md.verticalSpace,
              SignUpSignInPrompt(controller: controller),
              USizes.md.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}

