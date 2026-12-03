import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class ProviderHeaderInfo extends StatelessWidget {
  const ProviderHeaderInfo({
    super.key,
    required this.name,
    required this.profession,
    required this.onChatTap,
  });

  final String name;
  final String profession;
  final VoidCallback onChatTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: context.tt.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 20.spMin,
                color: UColors.textDark,
              ),
            ),
            2.verticalSpace,
            Text(
              profession,
              style: context.tt.bodyMedium?.copyWith(
                color: UColors.darkGrey,
                fontSize: 14.spMin,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: onChatTap,
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: 44.r,
            height: 44.r,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF0E2372),
            ),
            child: Icon(
              Icons.chat_bubble_outline_rounded,
              color: UColors.white,
              size: 20.spMin,
            ),
          ),
        ),
      ],
    );
  }
}
