import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/features/home/data/models/category_item_model.dart';
import 'package:job_sync/features/home/data/models/service_category_group_model.dart';
import 'category_item_card.dart';

class CategoryHorizontalList extends StatelessWidget {
  const CategoryHorizontalList({
    super.key,
    required this.group,
    required this.onItemTap,
  });

  final ServiceCategoryGroupModel group;
  final void Function(CategoryItemModel item) onItemTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: group.items.length,
        separatorBuilder: (_, __) => 12.horizontalSpace,
        itemBuilder: (context, index) {
          final item = group.items[index];
          return CategoryItemCard(
            item: item,
            onTap: () => onItemTap(item),
          );
        },
      ),
    );
  }
}
