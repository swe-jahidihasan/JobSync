import 'package:flutter/material.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/forgot_password_controller.dart';

class ForgotPasswordEmailField extends StatelessWidget {
  const ForgotPasswordEmailField({
    super.key,
    required this.controller,
  });

  final ForgotPasswordController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: UTexts.email,
      hintText: UTexts.enterYourEmail,
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.done,
    );
  }
}
