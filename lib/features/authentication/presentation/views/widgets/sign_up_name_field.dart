import 'package:flutter/material.dart';
import 'package:job_sync/core/common/custom_text_field.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';

class SignUpNameField extends StatelessWidget {
  const SignUpNameField({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      label: UTexts.preferredName,
      hintText: UTexts.enterYourName,
      controller: controller.nameController,
      keyboardType: TextInputType.name,
      textInputAction: TextInputAction.next,
    );
  }
}

