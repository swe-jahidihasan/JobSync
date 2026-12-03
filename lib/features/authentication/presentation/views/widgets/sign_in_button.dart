import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/common/custom_elevated_button.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';

class SignInButton extends StatelessWidget {
  const SignInButton({
    super.key,
    required this.controller,
  });

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: USizes.lg.w),
      child: CustomElevatedButton(
        onPressed: controller.onSignIn,
        buttonText: 'Sign In',
      ),
    );
  }
}
