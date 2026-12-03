import 'package:flutter/material.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';

class SignUpConfirmPasswordField extends StatelessWidget {
  const SignUpConfirmPasswordField({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: UTexts.confirmPassword,
      hintText: '****************',
      controller: controller.confirmPasswordController,
      obscureText: true,
      textInputAction: TextInputAction.done,
    );
  }
}

