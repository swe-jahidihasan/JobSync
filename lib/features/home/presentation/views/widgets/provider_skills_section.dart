import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/provider_skills_model.dart';

class ProviderSkillsSection extends StatelessWidget {
  const ProviderSkillsSection({
    super.key,
    required this.skillsSection,
  });

  final ProviderSkillsModel skillsSection;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills',
          style: context.tt.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 15.spMin,
            color: UColors.textDark,
          ),
        ),
        10.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: skillsSection.skills
              .map(
                (skill) => Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: UColors.white,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: const Color(0xFFE2E8F0),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    skill,
                    style: context.tt.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.spMin,
                      color: UColors.textDark,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
