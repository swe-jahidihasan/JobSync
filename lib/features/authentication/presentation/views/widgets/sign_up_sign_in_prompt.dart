import 'package:flutter/material.dart';
import 'package:job_sync/core/common/auth_prompt_row.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';

class SignUpSignInPrompt extends StatelessWidget {
  const SignUpSignInPrompt({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return AuthPromptRow(
      promptText: UTexts.alreadyHaveAccount,
      actionText: UTexts.signIn,
      onTap: controller.onNavigateToSignIn,
    );
  }
}

