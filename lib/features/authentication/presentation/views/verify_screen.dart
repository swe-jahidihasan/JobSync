import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:job_sync/core/common/custom_app_bar.dart';
import 'package:job_sync/core/common/otp_pin_fields.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/verify_controller.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/verify_button.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/verify_header.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/verify_illustration.dart';
import 'package:job_sync/features/authentication/presentation/views/widgets/verify_resend_prompt.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final VerifyController controller =
        Get.put(GetIt.instance<VerifyController>());

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: USizes.md.w,
            vertical: USizes.sm.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomAppBar(title: UTexts.verification),
              USizes.spaceBtwSections.verticalSpace,
              const VerifyHeader(),
              USizes.lg.verticalSpace,
              const VerifyIllustration(),
              USizes.spaceBtwSections.verticalSpace,
              OtpPinFields(
                controllers: controller.otpControllers,
                focusNodes: controller.focusNodes,
                onChanged: controller.onOtpChanged,
              ),
              USizes.lg.verticalSpace,
              VerifyResendPrompt(controller: controller),
              USizes.spaceBtwSections.verticalSpace,
              VerifyButton(controller: controller),
              USizes.lg.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
