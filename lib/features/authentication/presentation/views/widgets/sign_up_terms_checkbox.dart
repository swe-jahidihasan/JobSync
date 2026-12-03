import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/constants/texts.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/authentication/presentation/manager/controller/sign_up_controller.dart';

class SignUpTermsCheckbox extends StatelessWidget {
  const SignUpTermsCheckbox({
    super.key,
    required this.controller,
  });

  final SignUpController controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          controller.toggleTermsAccepted(!controller.isTermsAccepted.value),
      behavior: HitTestBehavior.opaque,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: USizes.iconMd.h,
            width: USizes.iconMd.w,
            child: Obx(
              () => Checkbox(
                value: controller.isTermsAccepted.value,
                onChanged: controller.toggleTermsAccepted,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                side: const BorderSide(color: UColors.primary, width: 1.5),
              ),
            ),
          ),
          USizes.sm.horizontalSpace,
          Expanded(
            child: Text(
              UTexts.termsAgreement,
              style: context.tt.bodySmall?.copyWith(
                color: UColors.textDark,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

