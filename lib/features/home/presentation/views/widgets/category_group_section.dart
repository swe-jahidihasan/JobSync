import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_sync/features/home/data/models/category_item_model.dart';
import 'package:job_sync/features/home/data/models/service_category_group_model.dart';
import 'category_horizontal_list.dart';
import 'category_section_title.dart';

class CategoryGroupSection extends StatelessWidget {
  const CategoryGroupSection({
    super.key,
    required this.group,
    required this.onItemTap,
  });

  final ServiceCategoryGroupModel group;
  final void Function(CategoryItemModel item) onItemTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategorySectionTitle(title: group.title),
        10.verticalSpace,
        CategoryHorizontalList(
          group: group,
          onItemTap: onItemTap,
        ),
      ],
    );
  }
}
