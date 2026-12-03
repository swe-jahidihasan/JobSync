import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/review_model.dart';

class ReviewItemTile extends StatelessWidget {
  const ReviewItemTile({
    super.key,
    required this.review,
  });

  final ReviewModel review;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 14.r,
              backgroundImage: AssetImage(review.reviewerAvatar),
            ),
            8.horizontalSpace,
            Text(
              review.reviewerName,
              style: context.tt.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 13.spMin,
                color: UColors.textDark,
              ),
            ),
            const Spacer(),
            Text(
              review.date,
              style: context.tt.bodySmall?.copyWith(
                color: const Color(0xFF9E9E9E),
                fontSize: 11.spMin,
              ),
            ),
          ],
        ),
        4.verticalSpace,
        Row(
          children: List.generate(
            5,
            (starIndex) => Icon(
              Icons.star_rounded,
              color: starIndex < review.rating
                  ? const Color(0xFFFFB300)
                  : const Color(0xFFE0E0E0),
              size: 14.spMin,
            ),
          ),
        ),
        6.verticalSpace,
        Text(
          review.comment,
          style: context.tt.bodySmall?.copyWith(
            color: UColors.darkGrey,
            fontSize: 12.spMin,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
