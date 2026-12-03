import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';

class CategorySectionTitle extends StatelessWidget {
  const CategorySectionTitle({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        title,
        style: context.tt.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 15.spMin,
          color: UColors.textDark,
        ),
      ),
    );
  }
}
