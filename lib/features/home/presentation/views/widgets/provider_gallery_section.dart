import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/provider_gallery_model.dart';

class ProviderGallerySection extends StatelessWidget {
  const ProviderGallerySection({
    super.key,
    required this.gallerySection,
    required this.onViewAll,
  });

  final ProviderGalleryModel gallerySection;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Gallery',
              style: context.tt.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 15.spMin,
                color: UColors.textDark,
              ),
            ),
            GestureDetector(
              onTap: onViewAll,
              behavior: HitTestBehavior.opaque,
              child: Text(
                'View all',
                style: context.tt.bodySmall?.copyWith(
                  color: const Color(0xFF1E3A8A),
                  fontWeight: FontWeight.w600,
                  fontSize: 13.spMin,
                ),
              ),
            ),
          ],
        ),
        10.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: gallerySection.images
              .take(4)
              .map(
                (img) => ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                    img,
                    width: 72.w,
                    height: 72.h,
                    fit: BoxFit.cover,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
