import 'package:flutter/material.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';

class SignInEmailField extends StatelessWidget {
  const SignInEmailField({
    super.key,
    required this.controller,
  });

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: UTexts.email,
      hintText: 'Enter your email',
      controller: controller.emailController,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
    );
  }
}
