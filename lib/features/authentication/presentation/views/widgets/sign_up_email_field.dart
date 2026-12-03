import 'package:flutter/material.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';

class SignUpEmailField extends StatelessWidget {
  const SignUpEmailField({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: UTexts.email,
      hintText: UTexts.enterYourEmail,
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
    );
  }
}

