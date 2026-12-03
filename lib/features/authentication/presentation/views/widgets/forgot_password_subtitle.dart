import 'package:flutter/material.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class ForgotPasswordSubtitle extends StatelessWidget {
  const ForgotPasswordSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        UTexts.forgetPasswordSubtitle,
        style: context.tt.bodyMedium?.copyWith(
          color: UColors.darkerGrey,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
