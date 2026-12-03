import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/constants/sizes.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.suffixIcon,
    this.prefixIcon,
  });

  final String label;
  final String hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: context.tt.titleMedium,
        ),
        USizes.sm.verticalSpace,
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          obscureText: obscureText,
          style: context.tt.bodyMedium,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: context.tt.bodyMedium?.copyWith(
              color: UColors.darkGrey,
              fontSize: USizes.fontSizeSm.spMin,
            ),
            filled: true,
            fillColor: UColors.white,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            contentPadding: EdgeInsets.symmetric(
              horizontal: USizes.md.w,
              vertical: USizes.md.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(USizes.inputFieldRadius.r),
              borderSide: const BorderSide(width: 1, color: UColors.primary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(USizes.inputFieldRadius.r),
              borderSide: const BorderSide(width: 1, color: UColors.primary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(USizes.inputFieldRadius.r),
              borderSide: const BorderSide(width: 1.5, color: UColors.primary),
            ),
          ),
        ),
      ],
    );
  }
}

