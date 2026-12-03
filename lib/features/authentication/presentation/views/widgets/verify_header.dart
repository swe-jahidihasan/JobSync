import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class VerifyHeader extends StatelessWidget {
  const VerifyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          UTexts.verifyYourAccount,
          style: context.tt.headlineMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        USizes.sm.verticalSpace,
        Text(
          UTexts.verifySubtitle,
          style: context.tt.labelLarge?.copyWith(
            color: UColors.darkerGrey,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
