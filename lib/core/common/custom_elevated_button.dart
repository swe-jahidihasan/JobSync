import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/theme/widgets_theme/elevated_button_theme.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.buttonText,
    this.child,
    this.style,
  });

  final VoidCallback? onPressed;
  final String buttonText;
  final Widget? child;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45.h,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        child: child ?? Text(buttonText),
      ),
    );
  }
}
