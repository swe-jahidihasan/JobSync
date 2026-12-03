import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/core/constants/colors.dart';
import 'package:job_sync/core/extensions/context_extension.dart';
import 'package:job_sync/features/home/data/models/category_item_model.dart';

class CategoryItemCard extends StatelessWidget {
  const CategoryItemCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final CategoryItemModel item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 100.w,
        padding: EdgeInsets.symmetric(
          horizontal: 8.w,
          vertical: 12.h,
        ),
        decoration: BoxDecoration(
          color: UColors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: const Color(0xFFF0F3F6),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: item.imageAsset != null
                    ? Image.asset(
                        item.imageAsset!,
                        height: 42.h,
                        fit: BoxFit.contain,
                      )
                    : Icon(
                        item.iconData ?? Icons.build_rounded,
                        color: item.iconColor ?? UColors.primary,
                        size: 36.spMin,
                      ),
              ),
            ),
            8.verticalSpace,
            Text(
              item.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.tt.bodySmall?.copyWith(
                fontSize: 11.spMin,
                fontWeight: FontWeight.w500,
                color: UColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
