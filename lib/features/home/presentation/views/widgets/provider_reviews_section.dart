import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/review_model.dart';
import 'review_item_tile.dart';

class ProviderReviewsSection extends StatelessWidget {
  const ProviderReviewsSection({
    super.key,
    required this.reviews,
  });

  final List<ReviewModel> reviews;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Review',
          style: context.tt.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: 15.spMin,
            color: UColors.textDark,
          ),
        ),
        12.verticalSpace,
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reviews.length,
          separatorBuilder: (_, __) => 14.verticalSpace,
          itemBuilder: (context, index) => ReviewItemTile(review: reviews[index]),
        ),
      ],
    );
  }
}
