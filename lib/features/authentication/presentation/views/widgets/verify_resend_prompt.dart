import 'package:flutter/material.dart';
import 'package:job_sync/core/common/auth_prompt_row.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/verify_controller.dart';

class VerifyResendPrompt extends StatelessWidget {
  const VerifyResendPrompt({
    super.key,
    required this.controller,
  });

  final VerifyController controller;

  @override
  Widget build(BuildContext context) {
    return AuthPromptRow(
      promptText: UTexts.didNotGetCode,
      actionText: UTexts.resendCode,
      onTap: controller.onResendCode,
    );
  }
}
