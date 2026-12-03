import 'package:flutter/material.dart';
import 'package:job_sync/core/common/auth_prompt_row.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_in_controller.dart';

class SignInSignUpPrompt extends StatelessWidget {
  const SignInSignUpPrompt({
    super.key,
    required this.controller,
  });

  final SignInController controller;

  @override
  Widget build(BuildContext context) {
    return AuthPromptRow(
      promptText: UTexts.dontHave,
      actionText: UTexts.signUp,
      onTap: controller.onNavigateToSignUp,
    );
  }
}

