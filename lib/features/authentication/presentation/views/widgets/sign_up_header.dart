import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          UTexts.signUp,
          style: context.tt.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        USizes.sm.verticalSpace,
        Text(
          UTexts.signUpSubtitle,
          style: context.tt.bodyLarge?.copyWith(
            color: UColors.primary,
          ),
        ),
      ],
    );
  }
}

