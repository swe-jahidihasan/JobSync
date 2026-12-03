import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/provider_bio_model.dart';

class ProviderBioSection extends StatelessWidget {
  const ProviderBioSection({
    super.key,
    required this.bioSection,
  });

  final ProviderBioModel bioSection;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bio',
          style: context.tt.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 15.spMin,
            color: UColors.textDark,
          ),
        ),
        8.verticalSpace,
        Text(
          bioSection.bio,
          style: context.tt.bodySmall?.copyWith(
            color: UColors.darkGrey,
            fontSize: 12.spMin,
            height: 1.45,
          ),
        ),
      ],
    );
  }
}
