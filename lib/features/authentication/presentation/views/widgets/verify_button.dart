import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/verify_controller.dart';

class VerifyButton extends StatelessWidget {
  const VerifyButton({
    super.key,
    required this.controller,
  });

  final VerifyController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: USizes.lg.w),
      child: CustomElevatedButton(
        onPressed: controller.onVerifyCode,
        buttonText: UTexts.verifyCode,
      ),
    );
  }
}
